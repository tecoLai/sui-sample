#[test_only]
module hello_sui::counter_tests {
    use sui::test_scenario;
    use hello_sui::counter::{Self, Counter};

    #[test]
    fun test_counter_flow() {
        let admin = @0xAD; // 管理者のアドレスを定義
        
        // 1. テストシナリオの開始（管理者が操作）
        let mut scenario_val = test_scenario::begin(admin);
        let scenario = &mut scenario_val;
        
        {
            // カウンターの作成を実行
            counter::create(test_scenario::ctx(scenario));
        };

        // 2. 次のトランザクション：値を増加させる
        test_scenario::next_tx(scenario, admin);
        {
            // 作成された Counter オブジェクトを抽出
            let mut cnt = test_scenario::take_from_sender<Counter>(scenario);
            
            // 初期値が 0 であることを確認
            assert!(counter::value(&cnt) == 0, 0);

            // インクリメントを実行
            counter::increment(&mut cnt);

            // 値が 1 になったか確認
            assert!(counter::value(&cnt) == 1, 0);

            // オブジェクトを返却（重要：Sui では取り出したものを戻す必要がある）
            test_scenario::return_to_sender(scenario, cnt);
        };

        test_scenario::end(scenario_val);
    }
}