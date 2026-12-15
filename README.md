# Developing MATLAB Apps Using the Model-View-Controller Pattern

[![View Develop MATLAB Model-View-Controller Apps on File Exchange](readme/matlab-file-exchange.svg)](https://www.mathworks.com/matlabcentral/fileexchange/110310-develop-matlab-model-view-controller-apps)
[![Open in MATLAB Online](readme/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?repo=mathworks/matlab-model-view-controller&project=matlab.toml)
[![MATLAB MVC Actions](https://github.com/mathworks/matlab-model-view-controller/actions/workflows/mvc-ci.yml/badge.svg)](https://github.com/mathworks/matlab-model-view-controller/actions/workflows/mvc-ci.yml)

This repository contains the MATLAB® code for the technical article [Developing MATLAB Apps Using the Model-View-Controller (MVC) Pattern](https://www.mathworks.com/company/newsletters/articles/developing-matlab-apps-using-the-model-view-controller-pattern.html). The article provides a step-by-step guide for building a small MVC application. You can inspect the source code and modify it to suit your own application needs.

Developing an application using MVC can help address the following common development concerns when creating large-scale applications:
<ul>
<li>Best practices and guidelines for structuring the code base to allow future growth.</li>
<li>Using a combination of functional and object-oriented programming.</li>
<li>Working effectively with MATLAB® graphics and user-interface control objects.</li>
<li>Enabling collaboration within a team by separating the application into components, which are developed and tested simultaneously.</li>
</ul>

To learn more about developing applications using MATLAB®, check out the training courses [Building Interactive Applications in MATLAB®](https://www.mathworks.com/learn/training/building-interactive-applications-in-matlab.html) and [Advanced MATLAB® Application Development](https://www.mathworks.com/learn/training/advanced-matlab-application-development.html).

For an example of a larger app built using MVC, see the code in the [Creating a Flight Tracking Dashboard](https://github.com/MATLAB-Graphics-and-App-Building/flight-tracking-dashboard) repo.

## Installation and Getting Started

The examples are provided as a [MATLAB toolbox](https://www.mathworks.com/help/matlab/matlab_prog/create-and-share-custom-matlab-toolboxes.html).

1. Download the latest toolbox file ([`Develop_MATLAB_Model_View_Controller_Apps.mltbx`](https://github.com/mathworks/matlab-model-view-controller/releases/latest/download/Develop_MATLAB_Model_View_Controller_Apps.mltbx)), or an earlier version from the [Releases](https://github.com/mathworks/matlab-model-view-controller/releases) section on GitHub.
2. Double-click on the toolbox installer (the `Develop_MATLAB_Model_View_Controller_Apps.mltbx` file) to install the toolbox.
3. Verify the toolbox installation by entering `>> ver mvcapp` at the MATLAB command line.
4. Run the application by entering `>> launchMVCApp` at the MATLAB command line.

### [MathWorks&reg;](https://www.mathworks.com) Product Requirements

The installed toolbox requires MATLAB R2024b or a later release.

- [MATLAB&reg;](https://www.mathworks.com/products/matlab.html)

Opening and building the TOML source project requires MATLAB R2026b or a
later release. If you would like to run the tests associated with the
project, you will also need to install the
[Test Framework Extensions](https://github.com/mathworks/test-framework-extensions) toolbox (download the latest release [here](https://github.com/mathworks/test-framework-extensions/releases/latest)).

## License
The license is available in the [license.txt](license.txt) file in this GitHub repository.

Copyright 2021-2026 The MathWorks, Inc.

## Community Support
[MATLAB Central](https://www.mathworks.com/matlabcentral)

