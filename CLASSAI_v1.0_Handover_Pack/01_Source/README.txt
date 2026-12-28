01_Source
=========
Sanitised source code, mobile sources, build artefacts, third-party licence / SBOM register.

REQUIRED CONTENT
  - XLS-33  CLASSAI_v1.0_33_Third_Party_Licence_and_SBOM_Register.xlsx
  - Sanitised source code archive (name: <CODE>_<VERSION>_source_sanitised.zip)  [01_Source/  pattern .*_source_sanitised\.zip$]

RULES
  The source archive is built from a clean checkout of the tagged release. Remove .git history that contains secrets, node_modules/vendor if reproducible, logs, backups, uploads and personal data. Name: <CODE>_<VERSION>_source_sanitised.zip. Put the SHA-256 in DOC-00.

NOT APPLICABLE?
  Keep the file or folder. Put a NOT_APPLICABLE.txt in the folder (see tools/NOT_APPLICABLE.template.txt) or mark the Word template STATUS: NOT APPLICABLE with reason and approver.
