// Paginated rentals list with sorting and metadata
query "rentals-paged" verb=GET {
  api_group = "lab8-goncharevich-api"

  input {
    int page filters=min:1
    int per_page filters=min:1|max:50
    enum order {
      values = ["asc", "desc"]
    }
  }

  stack {
    conditional {
      if ($input.order == "asc") {
        db.query rentals {
          sort = {rentals.created_at: "asc"}
          return = {type: "list", paging: {page: $input.page, per_page: $input.per_page, totals: true, metadata: true}}
        } as $model
      }
      else {
        db.query rentals {
          sort = {rentals.created_at: "desc"}
          return = {type: "list", paging: {page: $input.page, per_page: $input.per_page, totals: true, metadata: true}}
        } as $model
      }
    }
  }

  response = $model
}
