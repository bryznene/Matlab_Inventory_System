% =========================================================
%  INVENTORY MANAGEMENT SYSTEM - Entry Point
%  This is a SCRIPT (no function keyword) so addpath
%  runs before any function calls.
% =========================================================

% Get root folder and add ALL subfolders to MATLAB path
root = fileparts(mfilename('fullpath'));
addpath(genpath(root));

% Build file paths struct
paths.root  = root;
paths.users = fullfile(root, 'users.csv');
paths.cats  = fullfile(root, 'categories.csv');
paths.prods = fullfile(root, 'products.csv');
paths.sales = fullfile(root, 'sales.csv');
paths.inv   = fullfile(root, 'invoices.csv');

% Create CSV files if they do not exist yet
initFiles(paths);

% Launch the login screen
showLogin(paths);
