# Shell script for generation mocks

<img align="right" src="https://raw.githubusercontent.com/vroncevic/gen_mock/dev/docs/gen_mock_logo.png" width="25%">

**gen_mock** is shell tool for generation of mock header modules from interface header modules.

Developed in **[bash](https://en.wikipedia.org/wiki/Bash_(Unix_shell))** code: **100%**.

[![gen_mock_shell_checker](https://github.com/vroncevic/gen_mock/actions/workflows/gen_mock_shell_checker.yml/badge.svg)](https://github.com/vroncevic/gen_mock/actions/workflows/gen_mock_shell_checker.yml)

The README is used to introduce the modules and provide instructions on
how to install the modules, any machine dependencies it may have and any
other information that should be provided before the modules are installed.

[![GitHub issues open](https://img.shields.io/github/issues/vroncevic/gen_mock.svg)](https://github.com/vroncevic/gen_mock/issues) [![GitHub contributors](https://img.shields.io/github/contributors/vroncevic/gen_mock.svg)](https://github.com/vroncevic/gen_mock/graphs/contributors)

<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Installation](#installation)
- [Usage](#usage)
- [Dependencies](#dependencies)
- [Shell tool structure](#shell-tool-structure)
- [Docs](#docs)
- [Copyright and licence](#copyright-and-licence)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

### Installation

![Debian Linux OS](https://raw.githubusercontent.com/vroncevic/gen_mock/dev/docs/debtux.png)

Navigate to release **[page](https://github.com/vroncevic/gen_mock/releases)** download and extract release archive.

To install **gen_mock** type the following

```bash
tar xvzf gen_mock-1.0.tar.gz
cd gen_mock-1.0
cp -R ~/sh_tool/bin/   /root/scripts/gen_mock/ver.1.0/
cp -R ~/sh_tool/conf/  /root/scripts/gen_mock/ver.1.0/
cp -R ~/sh_tool/log/   /root/scripts/gen_mock/ver.1.0/
```

Self generated setup script and execution

```bash
./gen_mock_setup.sh    

[setup] installing App/Tool/Script gen_mock
	Thu Mar 26 07:18:25 PM CET 2026
[setup] clean up App/Tool/Script structure
[setup] copy structure
[setup] remove github editor configuration files
[setup] set App/Tool/Script permission
[setup] create symbolic link of App/Tool/Script
[setup] done

/root/scripts/gen_mock/ver.1.0/
├── bin
│   └── gen_mock.sh
├── conf
│   ├── gen_mock.cfg
│   ├── gen_mock.logo
│   └── gen_mock_util.cfg
└── log
    └── gen_mock.log

4 directories, 5 files
lrwxrwxrwx 1 root root 46 Mar 26 19:18 /root/bin/gen_mock -> /root/scripts/gen_mock/ver.1.0/bin/gen_mock.sh
```

Or You can use docker to create image/container.

### Usage

```bash
# Create symlink for shell tool
ln -s /root/scripts/gen_mock/ver.1.0/bin/gen_mock.sh /root/bin/gen_mock

# Setting PATH
export PATH=${PATH}:/root/bin/

# Start Cadence License Server
gen_mock 

gen_mock ver.1.0
Wed Dec  3 07:36:18 PM CET 2025

[check_root] Check permission for current session? [ok]
[check_root] Done


                                                                   ██
                                                                  ░██
      ██████   █████  ████████      ██████████   ██████   ██████  ░██  ██
     ██░░░░██ ██░░░██░░██░░░██     ░░██░░██░░██ ██░░░░██ ██░░░░██ ░██ ██ 
    ░██   ░██░███████ ░██  ░██      ░██ ░██ ░██░██   ░██░██       ░████  
    ░████████░██░░░░  ░██  ░██      ░██ ░██ ░██░██   ░██░██    ██ ░██░██ 
    ░░░░░░░██░░██████ ███  ███ ████ ░██ ░██ ░██░░██████ ░░██████  ░██░░██
     ███████  ░░░░░░ ░░░  ░░░ ░░░░  ░░  ░░  ░░  ░░░░░░    ░░░░░░  ░░  ░░ 
    ░░░░░░░
	                             
	Info   github.io/gen_mock ver.1.0
	Issue  github.io/issue
	Author vroncevic.github.io

  [USAGE] gen_mock [OPTIONS]
  [OPTIONS]
  [PATH] Interface file name path
  # Generate mock file for interface
  gen_mock com/icom.h
  [help | h] print this option
```

### Dependencies

**gen_mock** requires next modules and libraries
* sh_util [https://github.com/vroncevic/sh_util](https://github.com/vroncevic/sh_util)

### Shell tool structure

**gen_mock** is based on MOP.

Shell tool structure

```bash
sh_tool/
├── bin/
│   └── gen_mock.sh
├── conf/
│   ├── gen_mock.cfg
│   ├── gen_mock.logo
│   └── gen_mock_util.cfg
└── log/
    └── gen_mock.log
```

### Docs

[![Documentation Status](https://readthedocs.org/projects/gen_mock/badge/?version=latest)](https://gen_mock.readthedocs.io/projects/gen_mock/en/latest/?badge=latest)

More documentation and info at
* [https://apmodule.readthedocs.io/en/latest/](https://apmodule.readthedocs.io/en/latest/)
* [https://www.gnu.org/software/bash/manual/](https://www.gnu.org/software/bash/manual/)
* [http://csweb.cs.wfu.edu/gen_mock_programming_guide](http://csweb.cs.wfu.edu/~torgerse/Kokua/Irix_6.5.21_doc_cd/usr/share/Insight/library/SGI_bookshelves/SGI_Developer/books/FLEXlm_PG/sgi_html/index.html)

### Copyright and licence

[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-1.0) [![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)

Copyright (C) 2026 by [vroncevic.github.io/gen_mock](https://vroncevic.github.io/gen_mock)

**gen_mock** is free software; you can redistribute it and/or modify
it under the same terms as Bash itself, either Bash version 4.2.47 or,
at your option, any later version of Bash 4 you may have available.

Lets help and support FSF.

[![Free Software Foundation](https://raw.githubusercontent.com/vroncevic/gen_mock/dev/docs/fsf-logo_1.png)](https://my.fsf.org/)

[![Donate](https://www.paypalobjects.com/en_US/i/btn/btn_donateCC_LG.gif)](https://my.fsf.org/donate/)
