EHFS-1.0  -  PRODUCT HANDOVER & FREEZE PACK
Eduplex Solutions Pvt. Ltd. (ESPL) - Confidential

Product         : ClassAI School Management System  (CLASSAI)
Draft version   : 1.0
Freeze date     : 28-12-2026
Pack owner      : [[TBC]]

FOLDERS
  00_Handover             Handover & Freeze
  01_Source               Source & Releases
  02_Development          Development
  03_Database             Database
  04_Access               Access & Master Data
  05_Manuals              Manuals
  06_Training             Training
  07_Marketing            Marketing
  08_Mapping              Mapping & Traceability
  09_Deployment_Restore   Deployment & Restore
  10_Quality_Security     Quality & Security
  11_Operations_Support   Operations & Support
  12_Project_Records      Project Records
  13_Assets               Assets
  14_Legal_Commercial     Legal & Commercial

READ FIRST
  1. 00_Handover/CLASSAI_v1.0_00_Handover_and_Freeze_Certificate.docx
  2. 00_Handover/CLASSAI_v1.0_00_Product_Information_Collection_Checklist.xlsx
  3. 00_Handover/CLASSAI_v1.0_34_Handover_Master_Index.xlsx

RULES OF THIS PACK
  - The structure is fixed by the ESPL Product Handover & Freeze Standard. Never rename, add or remove numbered folders or mandatory files.
  - Every mandatory file exists. If it does not apply, it says so inside (STATUS: NOT APPLICABLE + reason + approver).
  - No real secret, password, key or personal data anywhere in this pack.
  - A frozen pack is never edited. A change creates a new version and a new pack.
  - Validate before release:  python tools/validate_pack.py <this folder> --strict --index

PDF COPIES
  Word files are the masters. PDF copies are generated at freeze with tools/make_pdfs.sh and stored beside the Word file.
