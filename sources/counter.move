module hello_sui::counter {
    use sui::object::{Self, UID};
    use sui::transfer;
    use sui::tx_context::{Self, TxContext};

    // カウンターオブジェクトの定義
    // key 能力を持つことで、グローバルストレージに保存可能なオブジェクトとなる
    public struct Counter has key {
        id: UID,
        value: u64,
    }

    // 新しいカウンターを作成し、呼び出し元（sender）に転送する
    // entry 関数は CLI や SDK から直接呼び出し可能
    public entry fun create(ctx: &mut TxContext) {
        let counter_obj = Counter {
            id: object::new(ctx),
            value: 0,
        };
        // 作成したオブジェクトを送信者に送る
        transfer::transfer(counter_obj, tx_context::sender(ctx));
    }

    // カウント値を 1 増加させる
    // 既存の Counter オブジェクトをミュータブル参照（&mut）として受け取る
    public entry fun increment(counter: &mut Counter) {
        counter.value = counter.value + 2;
    }

    // これにより、外部モジュールから value を読み取れるようになります
    public fun value(counter: &Counter): u64 {
        counter.value
    }
}