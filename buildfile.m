function plan = buildfile()
%buildfile Build file for the Develop MATLAB Model-View-Controller
% Apps toolbox.

% Copyright 2025-2026 The MathWorks, Inc.

% Define the build plan.
plan = buildplan( localfunctions() );

% Folders of interest.
prj = plan.RootFolder;
tbx = fullfile( prj, "tbx" );
code = fullfile( tbx, tbxname() );
tests = fullfile( prj, "tests" );

% Package the toolbox by default.
plan.DefaultTasks = "package";

% Add the clean task.
plan("clean") = matlab.buildtool.tasks.CleanTask();

% Add the check task group.
plan("check:code") = matlab.buildtool.tasks.CodeIssuesTask( prj, ...
    "IncludeSubfolders", true, ...
    "Configuration", "factory", ...
    "Description", ...
    "Assert that there are no code issues in the project.", ...
    "ErrorThreshold", 0, ...
    "WarningThreshold", 0, ...
    "InfoThreshold", 0 );

plan("check:project") = matlab.buildtool.Task( ...
    "Description", "Run MATLAB project checks", ...
    "Actions", @checkProject, ...
    "Inputs", prj );

plan("check:version") = matlab.buildtool.Task( ...
    "Description", "Check Contents.m and matlab.toml versions match", ...
    "Actions", @checkVersion );

% Add a test task.
plan("test") = matlab.buildtool.tasks.TestTask( tests, ...
    "Strict", true, ...
    "Description", "Assert that all project tests pass.", ...
    "SourceFiles", code, ...
    "RunOnlyImpactedTests", true, ...
    "TestResults", ".buildtool/test-results.xml", ...
    "CodeCoverageResults", ".buildtool/coverage.xml", ...
    "Dependencies", "check" );

% Add the package task.
plan("package") = matlab.buildtool.tasks.PackageTask( ...
    "Develop_MATLAB_Model_View_Controller_Apps", ...    
    "Dependencies", "test" );
plan("package").Actions(end+1) = @versionPackage;

% Recheck the release tag on every package build.
plan("package").DisableIncremental = true;
plan("package").DisableOutputCache = true;

end % buildfile

function name = tbxname()
%TBXNAME Toolbox short name.

name = "mvcapp";

end % tbxname

function [versionName, versionString] = toolboxVersion()
%TOOLBOXVERSION Read the toolbox name and version from Contents.m.

v = ver( tbxname() );
versionName = v(1).Name;
versionString = v(1).Version;

end % toolboxVersion

function checkProject( ~ )
%CHECKPROJECT Identify and report any project issues.

% Update the project dependencies.
prj = currentProject();
prj.updateDependencies();

% Run the checks.
checkResults = table( prj.runChecks() );

% Log any failed checks.
passed = checkResults.Passed;
notPassed = ~passed;
if any( notPassed )
    disp( checkResults(notPassed, :) )
else
    fprintf( 1, "** All project checks passed.\n\n" )
end % if

% Check that all checks have passed.
assert( all( passed ), ...
    "buildfile:checkProject:ProjectCheckFailed", ...
    "At least one project check has failed. " + ...
    "Resolve the failure(s) shown above to continue." )

end % checkProject

function checkVersion( ~ )
%CHECKVERSION Ensure Contents.m and matlab.toml versions match.

[versionName, versionString] = toolboxVersion();

% Check package version for consistency.
toml = string( splitlines( fileread( "matlab.toml" ) ) );
versionLine = toml(startsWith( toml, "version = " ));
tomlVersion = strip( extractAfter( versionLine, "version = " ), ...
    "both", """" );
assert( versionString == tomlVersion, ...
    "buildfile:checkVersion:VersionPackageMismatch", ...
    "%s version %s (from Contents.m) does not " + ...
    "match the package version %s (in matlab.toml).", ...
    versionName, versionString, tomlVersion )

end % checkVersion

function versionPackage( ~ )
%VERSIONPACKAGE Ensure the package version matches the release tag.

% Check version and tag compatibility for release.
if strcmp( getenv( "GITHUB_ACTIONS" ), "true" )
    [versionName, versionString] = toolboxVersion();
    ref = string( getenv( "GITHUB_REF" ) );
    gitTagNumber = extractAfter( ref, "refs/tags/v" );
    assert( versionString == gitTagNumber, ...
        "buildfile:versionPackage:VersionTagMismatch", ...
        "%s package version %s (from Contents.m) does not " + ...
        "match the current Git tag number (%s).", ...
        versionName, versionString, gitTagNumber )
end % if

end % versionPackage