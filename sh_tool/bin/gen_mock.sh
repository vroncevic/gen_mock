#!/bin/bash
#
# @brief   
# @version ver.1.0
# @date    Thu Mar 26 06:15:52 PM CET 2026
# @company None, free software to use 2026
# @author  Vladimir Roncevic <elektron.ronca@gmail.com>
#
UTIL_ROOT=/root/scripts
UTIL_VERSION=ver.1.0
UTIL=${UTIL_ROOT}/sh_util/${UTIL_VERSION}
UTIL_LOG=${UTIL}/log

.    ${UTIL}/bin/hash.sh
.    ${UTIL}/bin/check_op.sh
.    ${UTIL}/bin/check_root.sh
.    ${UTIL}/bin/check_tool.sh
.    ${UTIL}/bin/logging.sh
.    ${UTIL}/bin/load_conf.sh
.    ${UTIL}/bin/load_util_conf.sh
.    ${UTIL}/bin/progress_bar.sh
.    ${UTIL}/bin/display_logo.sh

GEN_MOCK_TOOL=gen_mock
GEN_MOCK_VERSION=ver.1.0
GEN_MOCK_HOME=${UTIL_ROOT}/${GEN_MOCK_TOOL}/${GEN_MOCK_VERSION}
GEN_MOCK_CFG=${GEN_MOCK_HOME}/conf/${GEN_MOCK_TOOL}.cfg
GEN_MOCK_UTIL_CFG=${GEN_MOCK_HOME}/conf/${GEN_MOCK_TOOL}_util.cfg
GEN_MOCK_LOGO=${GEN_MOCK_HOME}/conf/${GEN_MOCK_TOOL}.logo
GEN_MOCK_LOG=${GEN_MOCK_HOME}/log

declare -A GEN_MOCK_USAGE=(
    [USAGE_TOOL]="${GEN_MOCK_TOOL}"
    [USAGE_ARG1]="[PATH] Interface file name path"
    [USAGE_EX_PRE]="# Generate mock file for interface"
    [USAGE_EX]="${GEN_MOCK_TOOL} com/icom.h"
)

declare -A GEN_MOCK_LOGGING=(
    [LOG_TOOL]="${GEN_MOCK_TOOL}"
    [LOG_FLAG]="info"
    [LOG_PATH]="${GEN_MOCK_LOG}"
    [LOG_MSGE]="None"
)

declare -A PB_STRUCTURE=(
    [BW]=50
    [MP]=100
    [SLEEP]=0.01
)

declare -A GEN_MOCK_LOGO_DATA=(
    [OWNER]="vroncevic"
    [REPO]="${GEN_MOCK_TOOL}"
    [VERSION]="${GEN_MOCK_VERSION}"
    [LOGO]="${GEN_MOCK_LOGO}"
)

TOOL_DBG="false"
TOOL_LOG="false"
TOOL_NOTIFY="false"

#
# @brief   Main function 
# @param   Value required interface file path
# @exitval Function __gen_mock exit with integer value
#            0   - tool finished with success operation
#            128 - missing argument(s) from cli
#            129 - failed to load tool script configuration from files
#            130 - failed to load interface module
#
# @usage
# @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
#
# __gen_mock $INTERFACE_FILE_PATH
#
function __gen_mock {
    local INTERFACE_FILE_PATH=$1
    if [[ -n "${INTERFACE_FILE_PATH}" ]]; then
        display_logo GEN_MOCK_LOGO_DATA
        local FUNC=${FUNCNAME[0]} MSG="None"
        local STATUS_CONF STATUS_CONF_UTIL STATUS
        MSG="Loading basic and util configuration!"
        info_debug_message "$MSG" "$FUNC" "$GEN_MOCK_TOOL"
        progress_bar PB_STRUCTURE
        declare -A config_gen_mock=()
        load_conf "$GEN_MOCK_CFG" config_gen_mock
        STATUS_CONF=$?
        declare -A config_gen_mock_util=()
        load_util_conf "$GEN_MOCK_UTIL_CFG" config_gen_mock_util
        STATUS_CONF_UTIL=$?
        declare -A STATUS_STRUCTURE=(
            [1]=$STATUS_CONF [2]=$STATUS_CONF_UTIL
        )
        check_status STATUS_STRUCTURE
        STATUS=$?
        if [ $STATUS -eq $NOT_SUCCESS ]; then
            MSG="Force exit!"
            info_debug_message_end "$MSG" "$FUNC" "$GEN_MOCK_TOOL"
            exit 129
        fi
        TOOL_DBG=${config_gen_mock[DEBUGGING]}
        TOOL_LOG=${config_gen_mock[LOGGING]}
        TOOL_NOTIFY=${config_gen_mock[EMAILING]}
        if [ ! -f "$INTERFACE_FILE_PATH" ]; then
            MSG="Interface file does not exist!"
            info_debug_message_end "$MSG" "$FUNC" "$GEN_MOCK_TOOL"
            return 130
        fi
        local FILENAME=$(basename "$INTERFACE_FILE_PATH")
        local DIR_PATH=$(dirname "$INTERFACE_FILE_PATH")
        local BASE_NAME="${FILENAME%.*}" 
        local MOCK_FILE="test_mock_${BASE_NAME}.h"
        # Extract Copyright/Header block
        local COPYRIGHT_HEADER=$(head -n 18 "$INTERFACE_FILE_PATH" | grep "^///" | sed "s/ $FILENAME/ $MOCK_FILE/")
        # Extract Full Namespace
        local RAW_NAMESPACE=$(grep -v '^/' "$INTERFACE_FILE_PATH" | grep "namespace" | head -n 1 | awk '{print $2}' | sed 's/[{; ]//g')
        # Extract Class Name
        local INTERFACE_NAME=$(grep -v '^/' "$INTERFACE_FILE_PATH" | grep -E "class [A-Za-z0-9_]+" | head -n 1 | sed -E 's/.*class\s+([A-Za-z0-9_]+).*/\1/')
        # Create mock namespace
        local MOCK_NAMESPACE="${RAW_NAMESPACE}::mock"
        # Start generating the file
        echo "$COPYRIGHT_HEADER" > "$MOCK_FILE"
        cat <<EOF >> "$MOCK_FILE"
#pragma once

#include <$DIR_PATH/$FILENAME>
#include <gmock/gmock.h>

////////////////////////////////////////////////////////////////////////////////////////////////////////
/// @namespace $MOCK_NAMESPACE
/// @brief Namespace for mock of interface $INTERFACE_NAME
namespace $MOCK_NAMESPACE
{
    ////////////////////////////////////////////////////////////////////////////////////////////////////
    /// @name Local Type Aliases
    /// @{
    using $INTERFACE_NAME = $RAW_NAMESPACE::$INTERFACE_NAME;
    /// @}
    ////////////////////////////////////////////////////////////////////////////////////////////////////

    class Mock$INTERFACE_NAME : public $INTERFACE_NAME
    {
    public:
EOF

        # Parse Virtual Methods
        grep -v '^/' "$INTERFACE_FILE_PATH" | grep "virtual" | grep "= 0;" | while read -r line; do
            [[ "$line" == *"~"* ]] && continue
            # Clean the line signature
            local CORE=$(echo "$line" | sed -E 's/^\s*virtual\s+//; s/\s*=\s*0\s*;.*$//')
            # Extract components
            local RET_TYPE=$(echo "$CORE" | sed -E 's/(.*)\s+[A-Za-z0-9_]+\s*\(.*/\1/')
            local FUNC_NAME=$(echo "$CORE" | sed -E 's/.* ([A-Za-z0-9_]+)\s*\(.*/\1/')
            local PARAMS=$(echo "$CORE" | sed -E 's/^[^\(]*\((.*)\)[^)]*$/\1/')
            # Determine if method is const
            local SPECIFIERS
            if [[ "$CORE" =~ \)\ const ]]; then
                SPECIFIERS="(const, override)"
            else
                SPECIFIERS="(override)"
            fi
            echo "        MOCK_METHOD($RET_TYPE, $FUNC_NAME, ($PARAMS), $SPECIFIERS);" >> "$MOCK_FILE"
        done
        cat <<EOF >> "$MOCK_FILE"
    };
} // namespace $MOCK_NAMESPACE
EOF

        echo "Done! Generated $MOCK_FILE"
        echo "Include path set to: <$DIR_PATH/$FILENAME>"
        exit 0
    fi
    usage GEN_MOCK_USAGE
    exit 128
}

#
# @brief   Main entry point
# @params  required values operation and vendor type of license
# @exitval Script tool gen_mock exit with integer value
#            0   - tool finished with success operation
#            127 - run tool script as root user from cli
#            128 - missing argument(s) from cli
#            129 - failed to load tool script configuration from files
#            130 - failed to load interface module
#
printf "\n%s\n%s\n\n" "${GEN_MOCK_TOOL} ${GEN_MOCK_VERSION}" "`date`"
check_root
STATUS=$?
if [ $STATUS -eq $SUCCESS ]; then
    __gen_mock $1
fi

exit 127
