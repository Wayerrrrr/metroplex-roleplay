#include <YSI\y_hooks>

forward OnCompanyCreated(id);
public OnCompanyCreated(id)
{
    CompanyData[id][companyID] = cache_insert_id();
    Company_Save(id);
    return 1;
}

forward Company_Load();
public Company_Load()
{
    if(cache_num_rows())
	{
		for(new i = 0; i != cache_num_rows(); i++)
		{
            Iter_Add(ServerCompany, i);

            cache_get_field_content(i, "companyName", CompanyData[i][companyName], 128);
            cache_get_field_content(i, "companyLeader", CompanyData[i][companyLeader], MAX_PLAYER_NAME);

            CompanyData[i][companyID] = cache_get_field_int(i, "companyID");
        }
        printf("*** Loaded %d Companie's", cache_num_rows());
    }
    return 1;
}

hook OnGameModeInitEx()
{
	mysql_pquery(g_iHandle, "SELECT * FROM `company` ORDER BY `companyID` ASC LIMIT "#MAX_DYNAMIC_COMPANY";", "Company_Load", "");
}