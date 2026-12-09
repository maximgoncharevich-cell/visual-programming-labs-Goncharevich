// Rentals filtered by status (query parameter)
query rentals-search verb=GET {
  api_group = "lab8-goncharevich-api"

  input {
    enum status {
      values = ["active", "completed", "cancelled"]
    }
  }

  stack {
    db.query rentals {
      where = $db.rentals.status == $input.status
      sort = {rentals.start_date: "desc"}
      return = {type: "list"}
    } as $model
  }

  response = $model
}
