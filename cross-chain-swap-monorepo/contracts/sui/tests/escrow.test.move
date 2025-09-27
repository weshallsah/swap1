// This file contains test cases for the escrow contract written in Move, ensuring that the contract behaves as expected under various scenarios. 

// Import necessary modules and dependencies for testing
import 0x1::account;
import 0x1::coin;
import 0x1::event;
import 0x1::time;
import 0x1::escrow;

// Define the test module
module 0x1::escrow_test {
    use super::escrow;

    // Test case for successful escrow creation
    public fun test_create_escrow() {
        // Setup test parameters
        let amount: u64 = 100;
        let hashlock: vector<u8> = vector::empty();
        let timelock: u64 = time::now_seconds() + 3600; // 1 hour from now

        // Create escrow
        let escrow_id = escrow::create_escrow(amount, hashlock, timelock);

        // Assert that the escrow was created successfully
        assert!(escrow::exists(escrow_id), 0);
    }

    // Test case for successful fund release
    public fun test_release_funds() {
        // Setup test parameters
        let escrow_id = test_create_escrow();
        let secret: vector<u8> = vector::empty(); // Replace with actual secret

        // Release funds
        escrow::release_funds(escrow_id, secret);

        // Assert that funds were released
        assert!(escrow::is_funds_released(escrow_id), 0);
    }

    // Test case for refund scenario
    public fun test_refund() {
        // Setup test parameters
        let escrow_id = test_create_escrow();

        // Wait for timelock to expire
        time::sleep(3600); // Simulate waiting for 1 hour

        // Refund funds
        escrow::refund(escrow_id);

        // Assert that funds were refunded
        assert!(escrow::is_funds_refunded(escrow_id), 0);
    }
}