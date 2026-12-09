# This file is reserved for potential security patches needing to be applied

# 20261130 - remove after 5.1.1
# prevents direct structfile extraction via STRUCT_FILE_EXTRACT_AN 664
pep_api_struct_file_extract_pre(*INSTANCE_NAME, *COMM, *STRUCTFILEOPRINP){
 *proxy_user = *COMM.proxy_user_name;
 *proxy_zone = *COMM.proxy_rods_zone;
 foreach(*row in SELECT USER_TYPE where USER_NAME = '*proxy_user' and USER_ZONE = '*proxy_zone') {
   *user_type = *row.USER_TYPE;
 }
 if ("rodsadmin" != *user_type) {
   writeLine('serverLog', 'pep_api_struct_file_extract_pre: prevented [*proxy_user#*proxy_zone] from directly extracting a structfile');
   failmsg(-169000, 'rcStructFileExtract is not allowed'); # SYS_NOT_ALLOWED
 }
}
