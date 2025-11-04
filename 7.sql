SELECT item_id FROM libraryitem 
where item_id NOT IN (SELECT item_id FROM operations) 
-- ?? 