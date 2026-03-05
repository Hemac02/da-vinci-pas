require_relative '../generated/v2.0.1/pas_client_submit_must_support_group'
require_relative '../generated/v2.0.1/pas_client_inquire_must_support_group'
require_relative 'must_support/pas_client_must_support_response_profiles_test'

module DaVinciPASTestKit
  module DaVinciPASV201
    class PASClientMustSupportGroup < Inferno::TestGroup
      id :pas_client_v201_must_support
      title 'Must Support Elements'

      description %(
        During these tests, the client will show that it supports all PAS-defined profiles and the must support
        elements defined in them. This includes

        - The ability to make prior authorization submission and inquiry requests that contain all
          PAS-defined profiles and their must support elements.
        - The ability to receive in responses to those requests all PAS-defined profiles and their
          must support elements and continue the prior authorization workflow as appropriate (not currently
          implemented in these tests).

        Clients under test will be asked to make additional requests to Inferno demonstrating coverage
        of all must support items in the requests. Note that Inferno will consider requests made during
        the workflow group of tests, so only profiles and must support elements not demonstrated during
        those tests need to be submitted as a part of these.
      )

      # 🔹 Ensure everything runs together
      run_as_group

      # 🔹 Inputs for tester-provided responses
      input :submit_responses,
            title: 'Submit Responses (JSON Array)',
            description: 'Optional list of ClaimResponse resources to use for $submit requests',
            optional: true

      input :inquire_responses,
            title: 'Inquire Responses (JSON Array)',
            description: 'Optional list of ClaimResponse resources to use for $inquire requests',
            optional: true

      # 🔹 Unified Receive Group
      group do
        title 'Receive $submit and $inquire requests'

        test do
          title 'Wait for $submit and $inquire requests'

          run do
            wait_for_requests(
              path: %r{Claim/\$(submit|inquire)},
              tag: :must_support_workflow
            )
          end
        end
      end

      group from: :pas_client_v201_submit_must_support
      group from: :pas_client_v201_inquire_must_support

      group do
        title 'Submit Response Must Support'
        
        test from: :pas_client_v201_must_support_response_profiles
      end
      
      group do
        title 'Inquire Response Must Support'
        
        test from: :pas_client_v201_must_support_response_profiles
      end

    end
  end
end 
