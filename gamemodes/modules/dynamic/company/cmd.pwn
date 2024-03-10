SSCANF:CompanyMenu(string[]) 
{
 	if(!strcmp(string,"create",true)) return 1;
 	else if(!strcmp(string,"delete",true)) return 2;
 	else if(!strcmp(string,"setleader",true)) return 3;
 	else if(!strcmp(string,"setname",true)) return 4;
 	return 0;
}

CMD:companymenu(playerid, params[])
{
	static index, action, nextParams[128];

	if(GetAdminLevel(playerid) < 8)
        return PermissionError(playerid);

	if(sscanf(params, "k<CompanyMenu>S()[128]", action, nextParams))
	{
		SendSyntaxMessage(playerid, "/companymenu [entity]");
		SendSyntaxMessage(playerid, "ENTITY: [create/delete/setleader/setname]");
		return 1;
	}

	switch(action)
	{
        case 1:
        {
            new name[128], leader[MAX_PLAYER_NAME];
            if(sscanf(nextParams, "s[128]s[MAX_PLAYER_NAME]", name, leader))
                return SendSyntaxMessage(playerid, "/companymenu [create] [name] [leader]");

            if((index = Company_Create(name, leader)) != -1) SendServerMessage(playerid, "Sukses membuat Company "YELLOW"id: %d"WHITE" dengan nama "BLUE"%s"WHITE".", index, name);
			else SendErrorMessage(playerid, "Jumlah Company sudah mencapai batas limit ("#MAX_DYNAMIC_COMPANY" companies)");
        }
        case 2:
        {
            if(sscanf(nextParams, "d", index))
				return SendSyntaxMessage(playerid, "/companymenu [delete] [companyid]");

			if(Company_Delete(index)) SendServerMessage(playerid, "Sukses menghapus Company "YELLOW"id: %d.", index);
			else SendErrorMessage(playerid, "ID Company yang kamu input tidak terdaftar!");
        }
        case 3:
        {
            new id, newLead[MAX_PLAYER_NAME];
            if(sscanf(nextParams, "ds[MAX_PLAYER_NAME]", id, newLead))
                return SendSyntaxMessage(playerid, "/companymenu [setleader] [companyid] [new leader (player name)]");

            if(Company_IsExists(id))
            {
                format(CompanyData[id][companyLeader], MAX_PLAYER_NAME, newLead); 
                SendServerMessage(playerid, "Sukses mengubah leader Company "YELLOW"id: %d"WHITE" menjadi "BLUE"%s"WHITE".", id, newLead);
            }
            else SendErrorMessage(playerid, "ID Company yang kamu input tidak terdaftar!");
        }
        case 4:
        {
            new id, newName[128];
            if(sscanf(nextParams, "ds[128]", id, newName))
                return SendSyntaxMessage(playerid, "/companymenu [setname] [companyid] [new name]");

            if(Company_IsExists(id)) 
            {
                format(CompanyData[id][companyName], 128, newName);
                SendServerMessage(playerid, "Sukses mengubah nama Company "YELLOW"id: %d"WHITE" menjadi "BLUE"%s"WHITE".", id, newName);
            }
            else SendErrorMessage(playerid, "ID Company yang kamu input tidak terdaftar!");
        }
    }
    return 1;
}

CMD:companies(playerid, params[])
{
    Company_List(playerid);
    return 1;
}