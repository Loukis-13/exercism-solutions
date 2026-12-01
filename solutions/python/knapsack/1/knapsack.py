def maximum_value(maximum_weight, items):
    combinations = [{"weight": 0, "value": 0}]
    for i in items:
        combinations.extend([{
            "weight": c["weight"] + i["weight"],
            "value": c["value"] + i["value"]
        } for c in combinations if c["weight"] + i["weight"] <= maximum_weight])

    return max(i["value"] for i in combinations)
