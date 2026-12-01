def nodes(preorder; inorder):
  .index = (.index // 0) |
  .parent = (.nodes.v // "") |
  if (preorder | length) > .index then
    {"nodes": {"v": preorder[.index]},
     "index": (.index+1),
     "parent": .parent}

    | if (preorder[.index] as $i | inorder | index($i)) < .index then
      nodes(preorder; inorder) as $r1
      | .nodes.l = $r1.nodes
      | .index = ($r1.index // .index)
    else
      .nodes.l = {}
    end

    | if (((preorder[.index] as $i | inorder | index($i)) > .index) 
          and (.parent as $p | $p == "" or ((inorder | index($p)) > .index)))
    then
      nodes(preorder; inorder) as $r2
      | .nodes.r = $r2.nodes
      | .index = ($r2.index // .index)
    elif (.index == (preorder | length - 1)) and (inorder[-2] != .parent) then
      .nodes.r = {"v": preorder[.index], "l":{}, "r":{}}
    else
      .nodes.r = {}
    end
  else
    {"nodes": {}}
  end
;

.preorder as $preorder |
.inorder as $inorder |
if (.preorder | length) != (.inorder | length) then
  "traversals must have the same length" | halt_error
elif (.preorder | sort) != (.inorder | sort) then
  "traversals must have the same elements" | halt_error
elif (.preorder | sort) != (.preorder | unique | sort) then
  "traversals must contain unique items" | halt_error
else
  nodes($preorder; $inorder).nodes
end
