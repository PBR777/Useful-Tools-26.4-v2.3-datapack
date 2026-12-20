summon item ~ ~ ~ {Item: {id: "knowledge_book"}, Tags:["target"]}
item replace entity @n[tag=target,type=item,dx=0] container.0 from entity @s container.0
tag @n[tag=target,type=item,dx=0] remove target
return 1
