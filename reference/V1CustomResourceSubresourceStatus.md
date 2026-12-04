# V1CustomResourceSubresourceStatus

CustomResourceSubresourceStatus defines how to serve the status
subresource for CustomResources. Status is represented by the
\`.status\` JSON path inside of a CustomResource. When set, \* exposes a
/status subresource for the custom resource \* PUT requests to the
/status subresource take a custom resource object, and ignore changes to
anything except the status stanza \* PUT/POST/PATCH requests to the
custom resource ignore changes to the status stanza

## Constructor


    V1CustomResourceSubresourceStatus$new(value = NULL)
    x <- V1CustomResourceSubresourceStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `value`:

  The value as sent on the wire (a string, number or list).
