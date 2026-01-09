%% uor.cls
%% University of Reading Computer Science Report Class
%% Converted from CS_report_template.tex

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{uor}[UoR Thesis Class]

% 1. Setup Key-Value Options for \documentclass
\RequirePackage{kvoptions}
\SetupKeyvalOptions{
    family=uor,
    prefix=uor@
}

% Define configurable fields with default values from the source
% Default Title
\DeclareStringOption[Title]{reporttitle}

% Default Student Name
\DeclareStringOption[FirstName(s) LastName]{studentname}

% Default Supervisor Name
\DeclareStringOption[Supervisor's Name]{supervisorname}

% Default Degree Name
\DeclareStringOption[Degree]{degreename}

% Default Degree Subject
\DeclareStringOption[Subject]{degreesubject}

% Default Department
\DeclareStringOption[Department]{department}

% Default Document Kind
\DeclareStringOption[thesis]{reportkind}

% Process the options
\ProcessKeyvalOptions*

% 2. Load Base Class
\LoadClass[a4paper,11pt,oneside]{book}

% 3. Load Required Packages
% FIX: Pass option to appendix to prevent clash if uor.sty loads it later
\PassOptionsToPackage{titletoc}{appendix}

% Required package from template
\RequirePackage{template/uor}
% Overwrite the pdftitle using the class variables
\hypersetup{
    pdftitle={\uor@reporttitle\ (\uor@studentname)}
}
\RequirePackage{graphicx}
\RequirePackage{caption}

% 4. Configuration settings
% Caption setup
\captionsetup[figure]{margin=1.5cm,font=small,name={Figure},labelsep=colon}
\captionsetup[table]{margin=1.5cm,font=small,name={Table},labelsep=colon}

% 5. Define the Title Page Command
\newcommand{\makecover}{
    \begin{titlepage}
        \begin{center}
            % Logo handling
            \includegraphics[width=5cm]{template/uorlogo.png}\\[0.5cm]

            {\LARGE \uor@department}\\[2cm]

            % Linespread adjustment for title
            \linespread{1.2}\Huge {
                \uor@reporttitle
            }
            \linespread{1}~\\[2cm]

            {\LARGE
                \uor@studentname
            }\\[1cm]

            {\Large
                \emph{Supervisor:} \uor@supervisorname
            }\\[2cm]

            % Fixed text + configurable degree
            \Large A \uor@reportkind~submitted in partial fulfilment of the requirements of\\
                    the University of Reading for the degree of \\
                    \uor@degreename \\
                    in \textit{\uor@degreesubject} \\[0.3cm]
            \vfill

            \today
        \end{center}
    \end{titlepage}
}

% 6. Define the Declaration Page Command
\newcommand{\makedeclaration}{
    \newpage
    \thispagestyle{empty}
    % Declaration Title
    \chapter*{\Large Declaration}

    % Declaration Text
    I, \uor@studentname, of the \uor@department, University of Reading, confirm that this is my own
    work and figures, tables, equations, code snippets, artworks, and illustrations in this report are original and have not been taken from any other person's work, except where the works of others have been explicitly acknowledged, quoted, and referenced.
    I understand that if failing to do so will be considered a case of plagiarism.
    Plagiarism is a form of academic misconduct and will be penalised accordingly.
    \\[1em]

    % Consent 1
    \noindent
    I give consent to a copy of my report being shared with future students as an exemplar.
    \\

    % Consent 2
    \noindent
    I give consent for my work to be made available more widely to members of UoR and public with interest in teaching, learning and research.
    ~\\[1cm]

    \begin{flushright}
        % Signature block
        \uor@studentname \\
        \today
    \end{flushright}
}
