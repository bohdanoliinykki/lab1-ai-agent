#![allow(non_snake_case)]

use hello::add;

#[test]
fn BasicAddition() {
    assert_eq!(add(2, 3), 5);
}
