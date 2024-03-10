Company_IsExists(id)
{
    if(Iter_Contains(ServerCompany, id))    
        return 1;

    return 0;
}

Company_Menu(playerid)
{
    new id = PlayerData[playerid][pInCompany];
    if(Company_IsExists(id))
    {
        Dialog_Show(playerid, CompanyMenu, DIALOG_STYLE_LIST, "Company Menu", "Information\nMembers\nAdd Member\n"RED"Kick Member", "Select", "Close");
    }
    return 1;
}

Company_List(playerid)
{
    new count = 0, string[256];
    format(string, sizeof(string), "#\tName\tMember Count\tLeader\n");
    foreach(new i : ServerCompany) if(Company_IsExists(i))
    {
        format(string, sizeof(string), "%s%d\t%s\t-\t%s", string, CompanyData[i][companyID], CompanyData[i][companyName], CompanyData[i][companyLeader]);
        count++;
    }
    if(count)
        return Dialog_Show(playerid, CompanyList, DIALOG_STYLE_TABLIST_HEADERS, "Official Companies", string, "Members", "Close");
    else
        return Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, "Official Companies", "There is no Official Companies.", "Close", "");
}

Company_Create(name[], leader[MAX_PLAYER_NAME])
{
    static
        index;

    if((index = Iter_Free(ServerCompany)) != cellmin)
	{
        Iter_Add(ServerCompany, index);

        format(CompanyData[index][companyName], 128, name);
        format(CompanyData[index][companyLeader], MAX_PLAYER_NAME, leader);

        mysql_tquery(g_iHandle, sprintf("INSERT INTO `company`(`companyName`,`companyLeader`) VALUES('%s', '%s');", CompanyData[index][companyName], CompanyData[index][companyLeader]), "OnCompanyCreated", "d", index);
        return index;
    }
    return -1;
}

Company_Delete(index)
{
	if(Company_IsExists(index))
	{
		Iter_Remove(ServerCompany, index);
		mysql_tquery(g_iHandle, sprintf("DELETE FROM `company` WHERE `companyID`='%d';", CompanyData[index][companyID]));
	
		new tmp_CompanyData[E_COMPANY];
		CompanyData[index] = tmp_CompanyData;
        
        format(CompanyData[index][companyName], 128, "-");
        format(CompanyData[index][companyLeader], MAX_PLAYER_NAME, "-");
		return 1;
	}
	return 0;
}

Company_Save(id)
{
    if(Company_IsExists(id)){
        mysql_tquery(g_iHandle, sprintf("companyName='%s', companyLeader='%s' WHERE companyID='%d'",
            SQL_ReturnEscaped(CompanyData[id][companyName]),
            SQL_ReturnEscaped(CompanyData[id][companyLeader]),
            CompanyData[id][companyID]
        ));
        return 1;
    }
    return 0;
}