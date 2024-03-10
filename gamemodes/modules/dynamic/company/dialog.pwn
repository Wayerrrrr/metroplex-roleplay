Dialog:CompanyMenu(playerid, response, listitem, inputtext[])
{
    new id = PlayerData[playerid][pInCompany];
    if(response)
    {
        switch(listitem)
        {
            case 0:
            {
                Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, "Company: Information", 
                sprintf(""YELLOW"--------[%s Company's]--------"WHITE"\n\n\
                Name: "YELLOW"%s"WHITE"\n\
                Leader: "YELLOW"%s"
                , CompanyData[id][companyName], CompanyData[id][companyLeader]), "Close", "");
            }
            case 1:
            {
                new count = 0, string[256];
                format(string, sizeof(string), "#\tName\tStatus\n");
                foreach(new i : Player) if(PlayerData[playerid][pInCompany] == id)
                {
                    format(string, sizeof(string), "%s%d\t%s\t"GREEN"Online", string, i, ReturnName(i));
                    count++;
                }
                if(count)
                    Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_TABLIST_HEADERS, "Company: Members", string, "Close", "");
            }
            case 2:
            {
                Dialog_Show(playerid, CompanyAddMember, DIALOG_STYLE_INPUT, "Company: Add Member", "Please input the name of the player you want to add to your company: "GREEN"(down below)", "Add", "Back");
            }
            case 3:
            {

            }
        }
    }
    return 1;
}

Dialog:CompanyAddMember(playerid, response, listitem, inputtext[])
{
    new id = PlayerData[playerid][pInCompany], targetid;
    if(response)
    {  
        if(!IsPlayerConnected(targetid))
            return SendErrorMessage(playerid, "The specified player is not connected.");

        //PlayerData[targetid][pInCompany] = id;
        PlayerData[targetid][pOfferCompany] = id;
        PlayerData[targetid][pOfferedBy] = playerid;

        SendCustomMessage(playerid, "OFFER", "You've offer "YELLOW"%s"WHITE" to join your company.", ReturnName(targetid));
        SendCustomMessage(targetid, "OFFER", "You has offered by "YELLOW"%s"WHITE" to join their company, use /acceptcompany to accept the offer.");
    }
    return 1;
}
