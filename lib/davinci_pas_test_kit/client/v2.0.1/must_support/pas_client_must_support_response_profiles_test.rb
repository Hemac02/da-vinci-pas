require_relative '../../../cross_suite/must_support/must_support_request_type_test'

module DaVinciPASTestKit
  module DaVinciPASV201
    class PasClientMustSupportResponseProfilesTest < DaVinciPASTestKit::MustSupportRequestTypeTest
      id :pas_client_v201_must_support_response_profiles
      title 'At least one instance of a response profile (ClaimResponse) is observed with all must support elements'

      description %(
        This test verifies that ClaimResponse resources returned by the payer
        include all required must support elements defined in the PAS IG.

        The test inspects ClaimResponse resources returned to the client and
        verifies that must support elements are present.
      )

      config(
        options: {
          profile_keys: ['claimresponse'],
          user_input_validation: false,
          ig_version: 'v2.0.1',
          type: 'response',
          operation: nil
        }
      )
    end
  end
end
