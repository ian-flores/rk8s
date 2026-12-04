# V1FieldsV1

FieldsV1 stores a set of fields in a data structure like a Trie, in JSON
format.

## Details

Each key is either a '.' representing the field itself, and will always
map to an empty set, or a string representing a sub-field or item. The
string will follow one of these four formats: 'f:\<name\>', where
\<name\> is the name of a field in a struct, or key in a map
'v:\<value\>', where \<value\> is the exact json formatted value of a
list item 'i:\<index\>', where \<index\> is position of a item in a list
'k:\<keys\>', where \<keys\> is a map of a list item's key fields to
their unique values If a key maps to an empty Fields value, the field
that key represents is part of the set.

The exact format is defined in sigs.k8s.io/structured-merge-diff

## Constructor


    V1FieldsV1$new(value = NULL)
    x <- V1FieldsV1$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `value`:

  The value as sent on the wire (a string, number or list).
