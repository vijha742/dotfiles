{{date}}                                               {{time}}
# Tasks for Today
```dataview
TASK
FROM ""
WHERE !completed AND (Due = date({{date:YYYY-MM-DD}}) OR scheduled = date({{date:YYYY-MM-DD}})) SORT Due ASC
```

# Journal


# What did you do today?


# What you shouldn't have done today ?

