#define MAX_DYNAMIC_COMPANY 50

enum E_COMPANY
{
    companyID,
    companyName[128],
    companyLeader[MAX_PLAYER_NAME],
}
new CompanyData[MAX_DYNAMIC_COMPANY][E_COMPANY],
    Iterator: ServerCompany<MAX_DYNAMIC_COMPANY>;