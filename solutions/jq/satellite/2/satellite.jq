def nodes(preorder; inorder):
  if preorder | length == 0 then
    {}
  else
    (preorder | first) as $v |
    (inorder | index($v)) as $i |
    {
      $v,
      "l": nodes(preorder[1 : $i+1]; inorder[: $i]),
      "r": nodes(preorder[$i+1 : ]; inorder[$i+1 :]),
    }
  end
;

if (.preorder | length) != (.inorder | length) then
  "traversals must have the same length" | halt_error
elif (.preorder | sort) != (.inorder | sort) then
  "traversals must have the same elements" | halt_error
elif .preorder | sort != unique then
  "traversals must contain unique items" | halt_error
else
  nodes(.preorder; .inorder)
end
