#import "@local/ethan-standard-style:0.1.0": *
#show: ekactl-style.with(
	section-number: 1,
	title: "Mechanics"
)

#let see(it) = [
	#set text(size: 10pt)
	_See_ #it
]

// ---- Operators and symbols ----
#let vn = math.arrow // vec name
#let cross = math.times
#let dot = math.dot.op
#let oint = math.integral.cont
#let infty = math.infinity

// ---- Units ----
#let unit(it) = math.upright(it)
#let Newton = unit("N")
#let kilogram = unit("kg")
#let metre = unit("m")
#let second = unit("s")
#let rad = unit("rad")

#show link: set text(blue)

= Miscellaneous

$ "% error" = ("observed" - "theoretical") / "theoretical" times 100% $

= Kinematics

== Constant acceleration

#see[#link("https://openstax.org/books/university-physics-volume-1/pages/3-4-motion-with-constant-acceleration")[OpenStax [3.4]], #link("https://www.feynmanlectures.caltech.edu/I_08.html")[Feynman [8]] MIT 8.01SC [#link("https://ocw.mit.edu/courses/8-01sc-classical-mechanics-fall-2016/mit801sc_f16_coursetextbook.pdf#page=71")[4], #link("https://ocw.mit.edu/courses/8-01sc-classical-mechanics-fall-2016/mit801sc_f16_coursetextbook.pdf#page=97")[5]]]

$ x &= x_0 + v_0 t + 1/2 a t^2 & wide v &= v_0 + a t \
 v^2 &= v_0^2 + 2 a Delta x & wide Delta x &= (v_0 + v) / 2 Delta t $

== Relative velocity

The velocity of $A$ relative to $B$ is the sum of the velocity of $A$ relative to $C$ and the velocity of $C$ relative to $B$:

$ vn(v)_(A, B) = vn(v)_(A, C) + vn(v)_(C, B) $

= Dynamics

== Newton's laws of motion

#see[#link("https://openstax.org/books/university-physics-volume-1/pages/5-introduction")[OpenStax [5]], ]

#definition(title: [Inertial reference frame])[
	A reference frame in which an object moves at constant velocity unless a force is applied to it.
]

#axiom(title: [Newton's first law])[
	Inertial reference frames exist, and the surface of the Earth is approximately inertial.
]

#axiom(title: [Newton's second law])[
	In an inertial reference frame,
	$ vn(F)_"net" = m vn(a), $
	where $vn(F)_"net"$ is the vector sum of the forces exerted on
  the object by its interactions with other objects.
]

#axiom(title: [Newton's third law])[
	Whenever an object $A$ exerts a force $vn(F)$ on object $B$, object $B$ exerts a force $-vn(F)$ of the same type on object $A$.
]

= Common forces

$F_T$ represents tension. It always points in the direction on which the rope pulls on the object. It is just the force which the rope applies to the object it's attached to; the main unique thing about it is that the rope can only pull, not push.

$F_N$ represents normal force. It takes the direction and magnitude necessary to prevent the object from passing through the surface that creates the normal force.

== Friction

#see[#link("https://openstax.org/books/university-physics-volume-1/pages/6-2-friction")[OpenStax [6.2]]]

$ f_s <= mu_s F_N $

The static friction takes the direction and magnitude necessary to prevent the object from moving in the direction parallel to the surface, until the magnitude reaches $mu_s F_N$. Upon surpassing $mu_s F_N$, the static friction is replaced by kinetic friction and the object starts moving:

$ f_k = mu_k F_N $

= Work and Energy

$ W = integral_a^b F(vn(r)) dot dif vn(r) $

In one dimension:

$ W = integral_a^b F(x) dif x $

#theorem(title: [Work-energy theorem])[
	The work is the change in kinetic energy:
	$ W = Delta K $
]

= Simple Harmonic Motion

The object is at rest at the #defname[equilibrium position]. $x = 0$ when the object is at equilibrium, and $x$ represents the distance and direction from the equilibrium. When you pull it to one direction, the #defname[restoring force] pulls the object back toward the equilibrium position. It oscillates back and forth, between $x = -A$ and $x = A$, where $A$ is the #defname[amplitude]. The #defname[period] is the amount of time to complete one oscillation, and the #defname[frequency] is the amount of oscillations that happen in one second (or some other time unit).

$
	x(t) &= A cos(omega t + phi) \
	v(t) &= -A omega sin(omega t + phi) \
	a(t) &= -A omega^2 cos(omega t + phi)
$

== Spring force

$
	F_s &= -k x \
	U_s &= 1/2 k x^2
$

$
	a &= -k/m x \
	v &= sqrt(k/m (A^2 - x^2))
$

= Simple Harmonic Motion (old)

$ x = A cos(omega t + phi) quad v = -omega A sin(omega t + phi) quad a = -omega^2 A cos(omega t + phi) $

$ x_max = A wide v_max = omega A wide a_max = omega^2 A wide F_max = m omega^2 A $

== Springs and Slinkies

$x$ represents the distance from the equilibrium.

If you put a mass on top of the slinky, $Delta x_"eq"$ represents the difference between the original equilibrium and the new equilibrium.

$ F_s = k x = m a wide F_(s_max) = k Delta x_"eq" = 9.8 Delta m $

$ f = 1/(2 pi) sqrt(k/m) wide T = 2 pi sqrt(m/k) wide omega = 2 pi f = sqrt(k/m) $

$ italic("SPE") = 1/2 k x^2 wide italic("KE") = 1/2 m v^2 $

$ italic("TME") = 1/2 k x^2 + 1/2 m v^2 = 1/2 k A^2 = 1/2 m v_max^2 $

== Springs in parallel and series

// Converted from https://en.wikipedia.org/wiki/Series_and_parallel_springs

#table(
	columns: 3,
	// columns: (1.6fr, 1fr, 1fr),
	// inset: 7pt,
	// align: left + horizon,
	table.header([*Quantity*], [*In Series*], [*In Parallel*]),
	[Equivalent spring constant],
	$ 1/k_"eq" = 1/k_1 + 1/k_2 $,
	$ k_"eq" = k_1 + k_2 $,
	// [Equivalent compliance],
	// $ c_"eq" = c_1 + c_2 $,
	// $ 1/c_"eq" = 1/c_1 + 1/c_2 $,
	[Deflection (elongation)],
	$ x_"eq" = x_1 + x_2 $,
	$ x_"eq" = x_1 = x_2 $,
	[Force],
	$ F_"eq" = F_1 = F_2 $,
	$ F_"eq" = F_1 + F_2 $,
	[Stored energy],
	$ E_"eq" = E_1 + E_2 $,
	$ E_"eq" = E_1 + E_2 $,
)

= Center of mass

The center of mass of an object which consists of masses at discrete points $vn(r)_1, vn(r)_2, vn(r)_3, ..., vn(r)_n$ is
$ vn(r)_"cm" = (sum m_i vn(r)_i) / (sum m_i) $

The center of mass of a solid object with variable density is
$ vn(r)_"cm" = (integral vn(r) dif m) / (integral dif m) $

To find the velocity or acceleration of the center of mass, replace $vn(r)_i$ with $vn(v)_i$ or $vn(a)_i$ in the above equations.

== Density

$
	"3D: density" wide & rho = M/V = (dif m)/(dif V) wide & (kilogram / metre^3) \
	"2D: surface density" wide & sigma = M/A = (dif m)/(dif A) wide & (kilogram / metre^2) \
	"1D: linear density" wide & lambda = M/L = (dif m)/(dif x) wide & (kilogram / metre)
$

= Momentum/Impulse

#definition(title: [Momentum])[
	#defname[Momentum] ($vn(p)$) is defined as:
	$ vn(p) = m vn(v) wide (Newton second = kilogram metre / second) $
]

#definition(title: [Impulse])[
	#defname[Impulse] is the integral of force over time. By the Impulse-Momentum Theorem, it is also the change in momentum.
	$ vn(J) = integral vn(F) dif t = Delta vn(p) = vn(F)_"net,avg" Delta t $
	Additionally,
	$ vn(F)_"net" = (dif vn(p))/(dif t) $
]

#theorem(title: [Conservation of momentum])[
	Momentum is conserved when there are no external forces acting upon the object.
]

= Rotational motion

#see[#link("https://ocw.mit.edu/courses/8-01sc-classical-mechanics-fall-2016/mit801sc_f16_coursetextbook.pdf#page=112")[MIT 8.01SC [6]]]

== Rotational kinematics

$vn(theta)$, angle, is the rotational equivalent of position.

$Delta theta$ is called angular displacement.

Below, $R$ is used to represent the radius of the rotation.

$
	"Angular velocity" = vn(omega) &= dv(vn(theta), t) quad (rad / second) \
	"Angular acceleration" = vn(alpha) &= dv(vn(omega), t) quad (rad / second^2) \
	"Arc length" = s &= R theta \
	"Velocity" = v &= R omega \
	"Acceleration" = a &= R alpha
$

At constant velocity, the angular velocity $omega$ is related to the period $T$ and frequency $f$ of rotation as follows:

$ omega = (2 pi)/T = 2 pi f $

=== Constant acceleration

Completely analogous to linear kinematics.

$ theta &= theta_0 + omega_0 t + 1/2 alpha t^2 & wide omega &= omega_0 + alpha t \
omega^2 &= omega_0^2 + 2 alpha Delta theta & wide Delta theta &= (omega_0 + omega) / 2 Delta t $

== Centripetal acceleration and force

The #defname[centripetal force] is the net force in the centripetal direction of a moving object, which causes the #defname[centripetal acceleration] that makes the object rotate.

The centripetal force and acceleration always points towards the center of the circle representing the object's path, and therefore is perpendicular to the velocity.

$ F_c = m a_c = m v^2 / r = m r omega^2 wide a_c = v^2 / r $

== Torque

$ vn(tau) = vn(r) cross vn(F) wide abs(tau) = abs(r) abs(F) sin theta $

== Rotational inertia

Where $r$ represents the distance between the axis of rotation and the object, $m$ represents mass, $I$ represents rotational inertia, and $K$ represents rotational kinetic energy:

$ I = m r^2 wide I_"total" := sum m_i r_i^2 = integral r^2 dif m wide K = 1/2 I omega^2 $

#theorem(title: [Parallel Axis Theorem])[
	If $d$ is the distance between the axis through the center of mass and the desired axis of rotation parallel to the axis through the center of mass, then the rotational inertia through the desired axis of rotation is
	$ I_"II" = I_"cm" + M d^2 $
]

== Newton's Second Law

$ sum tau = I alpha $

== Rotational kinetic energy

#definition(title: [Rotational kinetic energy])[
	$ K_"rot" = 1/2 I omega^2 $
]

#definition(title: [Rotational work])[
	$ W = integral tau thin dif theta = Delta K $
]

== Rolling

During rolling, the velocity of the center of mass is
$ v_"cm" = R omega $
in the direction of rolling. Add $v_"cm" = R omega$ to the tangential velocity, $R omega$ in the direction perpendicular to the radius.

When rolling at the maximum speed possible without slipping, the friction is
$ f_s = mu_s F_N $
Otherwise,
$ f_s < mu_s F_N $

== Angular momentum

$ vn(L) = I vn(omega) "  for solid objects" $

$ vn(L) = vn(r) cross vn(p) "  for point masses" $

$ L = r p sin(theta) = r m v sin(theta) "  for point masses" $

Note: angular velocity's direction is specified by right-hand rule.

The derivative of angular momentum is the net external torque.
$ dv(vn(L), t) = vn(tau)_"net, ext" $

== Equilibrium

If $sum F = 0$ and $sum tau = 0$, then the object is in equilibrium and therefore is not accelerating.

If $sum F = 0$ and $sum tau != 0$, then the object is accelerating in its rotation but has constant velocity.

If $sum F != 0$ and $sum tau = 0$, then the object is linearly accelerating but is not accelerating rotationally.

If $sum F != 0$ and $sum tau != 0$, then the object is in complex motion.

= Gravitation

== Dynamics in constant gravity

#definition(title: [Standard gravity])[
	The approximate strength of the gravitational field near Earth's surface:
	$ g approx 9.81 metre/second^2 $
]

#theorem(title: [Gravitational force])[
	In a constant gravitational field $g$, the force of gravity on an object of mass $m$ is
	$ F_g = m g. $
]

== Newtonian gravity

Using the equations which are similar to electrostatics:

#definition(title: [Gravitational constant])[
	$ G approx 6.67 times 10^(-11) (Newton metre^2) / kilogram^2 $
]

#definition(title: [Gravitational field])[
	The vector field $g$, which applies to all objects.

	The gravitational field points towards masses.

	$g$ is also the acceleration caused by gravity.
]

#theorem(title: [Newton's law of universal gravitation])[
	If stationary point or spherical masses $m_1$ and $m_2$ are near each other but not touching, then the magnitude of the gravitational force between the two objects is
	$ F_g = (G m_1 m_2) / r^2 $

	The objects are attracted to each other.
]

#theorem[
	The gravitational force on a stationary point or spherical mass $m$ is $F_g = m g$, where $g$ is the strength and direction of the gravitational field.
]

#theorem(title: [by Newton's law of universal gravitation])[
	The gravitational field at distance $r$ due to a stationary point or spherical mass $m$ is
	$ g = (G m) / r^2. $

	The gravitational field at distance $r$ due to a massive object whose total mass is $integral dif m$ is
	$ g = integral (G thin dif m) / r^2 $
	where $r$'s tail is at the mass and points towards the point for which we want to calculate $g$.
]

== Gravitational potential energy

#definition(title: [Gravitational potential energy])[
	The gravitational potential energy on $m_2$ caused by $m_1$ is
	$ U_g = -(G m_1 m_2) / r $
]

#theorem(title: [Escape speed])[
	The minimum speed required for an object to get infinitely far away from the surface of a planet with radius $R$ and mass $M$ is
	$ v = sqrt((2 G M) / R) $

	This can be found by equating the initial total energy (kinetic and gravitational) to 0.
]

== Orbit

#theorem[
	// CED 6.6.A.2.i (copied)
	In circular orbits, the system's total mechanical energy, the system's gravitational potential energy, and the satellite's angular momentum and kinetic energy are constant.

	// CED 6.6.A.3 (not copied)
	The kinetic energy of the orbiting body is
	$ K_g = -1/2 U_g $
	and the total energy of the system (orbiting body and massive body) is
	$ E_"total" = 1/2 U_g = -(G M m) / (2 r) $
]

#theorem[
	// CED 6.6.A.2.ii (copied)
	In elliptical orbits, the system's total mechanical energy and the satellite's angular momentum are constant, but the system's gravitational potential energy and the satellite's kinetic energy can each change.
]

#theorem(title: [Kepler's third law])[
	The period $T$ and radius $R$ of the circular orbit of a satellite around a massive object of mass $M$ is given by
	$ T^2 = (4 pi^2) / (G M) R^3 $
]

== Gravitational flux

Note - Newton's shell theorem is obvious from Gauss's Law. The AP exam expects you to know Newton's shell theorem but you can just know Gauss's Law.

#definition(title: [Gravitational flux ($Phi$)])[
	The flux through a surface with area vector $vn(A)$ is
	$ Phi = integral vn(g) dot dif vn(A) $
	where $vn(g)$ is the gravitational field that passes through the surface, and the area vector's magnitude is the area and direction is normal/perpendicular to the surface.
]

#definition(title: [Net flux])[
	The flux through any surface that encloses a mass.
]

#theorem(title: [Gauss's Law])[
	The net flux is proportional to the enclosed mass, and can be equated to the flux through the surface:
	$ Phi_"net" = -4 pi G M = oint vn(g) dot dif vn(A) $
]