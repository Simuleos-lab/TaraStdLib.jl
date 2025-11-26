# --- Lite context machinery ---

# --- MARK: Profile
# TODO/TAI disscus how to do global states correctly
# See Random.rng interface
const DEFAULT_LITE_PROFILE = DefaultLiteProfile()

# Users can set the global profile
global global_lite_profile::AbstractLiteProfile = DEFAULT_LITE_PROFILE

# --- MARK: unsafe_literepr
# TO OVERWRITE BY THE USER
# entry point to the lite pipeline
# - It si mark unsafe because it do not check that the 
# -- output is actually lite
# - his is the base... just a pass trow
unsafe_literepr(::AbstractLiteProfile, x) = x

# DO I need to support 
function unsafe_literepr(::AbstractLiteProfile, x::Dict)
end

# --- MARK: literepr
# - do not overwrite

# This garanty a lite object is returned or it error
# - this is the base
function literepr(ctx::AbstractLiteProfile, x)
    x1 = unsafe_literepr(ctx, x)
    @show x1
    islite(x1) || error("value is not lite, even after `unsafe_literepr`")
    return x1
end

# --- MARK: literepr: primitives
# - pass-through, no check for primitives

#### Nulls
literepr(::AbstractLiteProfile, x::Nothing) = x

#### Base scalar cases
literepr(::AbstractLiteProfile, x::Bool) = x
literepr(::AbstractLiteProfile, x::Integer) = x
literepr(::AbstractLiteProfile, x::AbstractFloat) = x
literepr(::AbstractLiteProfile, x::AbstractString) = x
literepr(::AbstractLiteProfile, x::Symbol) = x


# --- MARK: has_literepr
# This literaly checck if the `literepr` system will
# - lead to a lite representation
function has_literepr(ctx::AbstractLiteProfile, x)::Bool
    x1 = unsafe_literepr(ctx, x)
    return islite(x1)
end
