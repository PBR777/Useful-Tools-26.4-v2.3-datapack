function ut:items/name_book/set_name with entity @s SelectedItem.components."minecraft:writable_book_content".pages[0]
advancement revoke @s only ut:_using/name_book
