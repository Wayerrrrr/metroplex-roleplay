#define MAX_DYNAMIC_COMPANY 50
#define MAX_COMPANY_MEMBER 50

enum E_COMPANY
{
    companyID,
    companyName[128],
    companyLeader[MAX_PLAYER_NAME],
}

enum E_COMPANY_MEMBER
{
    cmemberID,
    cmemberCompanyID,
    cmemberName[MAX_PLAYER_NAME]
}

new CompanyData[MAX_DYNAMIC_COMPANY][E_COMPANY],
    CompanyMember[MAX_COMPANY_MEMBER][E_COMPANY_MEMBER],
    Iterator: ServerCompany<MAX_DYNAMIC_COMPANY>,
    Iterator: CompanyMember<MAX_COMPANY_MEMBER>;