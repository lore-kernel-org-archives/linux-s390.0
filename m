Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998346;
	b=U0YW7P4WlxRt/99dPHrm5PKZGXPD9t/NyR2k4hKTfc68bJ0HjFP+Dbzs4kQx0zUpmvB5
	 LZOi39i+1aQuiOyAVVfE6GqWKjK+n2mnVB8eJsmp6T7fmZDQEiFbBIGw96I86iqVfaTB4
	 7tub7T+pWFAeuo1+2MkpHJqlAfRPuQ1Ze1w8+NkjcfKI9qYWpdRW45vjL9lcUZwe5SPKD
	 HvW2pL0DZqN1HJ/LZDXfPibNc+bucWn4ZLLd9Ib8K7zrPG5Q5/P3hXs3oCeEHa/Nn1I3V
	 uOHwmsC5VYsOI6mgyJSain3nFZQTViTXid1HAuLOL5chRtbt2dpj9Ky9Dr6Gx8edWJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998346;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=uwCrUALOW2gSHAoJ783Gdfvvo6GeWkTX/Fd2vCC/nyo=;
	b=L09i8l4VGAwvyTxlqx1B701XrBXb82cfAYGLi3G6GmzsZCN1Va7tYWMl/9fjDGO0Y7tn
	 OykxJECh7NbGAE0e9sSctf1muc+RVK5PpQF9w8B2aur0NLM+3ufi/shO9JixsfdqKnpTa
	 mTA2uFW4ex5p4jU1nq1riS3M/KQgj0ipefs7rTI+KMjD8ykSpCeLlvjYV9AIYpwqDdby+
	 Ajj6tqarDKepKNpYpuc26/qL+/yxGlwi7v3iJU9fuCyqA24IbMBDYDcD4d52dn1f5dgL4
	 EjkbGWHXw66x/8aPEEUbbzDt4qnT+LMt7h6VhTSbTdwW8FLSNyx7dmHsLhdJRQFgGYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oeiclO6Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FA9606A31A;
	Fri, 11 Dec 2026 14:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oeiclO6Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 711A11F0092B;
	Fri, 11 Dec 2026 14:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998346;
	bh=uwCrUALOW2gSHAoJ783Gdfvvo6GeWkTX/Fd2vCC/nyo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oeiclO6QtwZ2SGH1jR0wtrST36RF2iqZ8xBal4y2P7bYD3AzdqHu6O47/umZAFRO/
	 2T5+xIHpQ0l6GjzpzM/HQuN01LwW2XGaVzoLSimpYp51G76ZDbIX45It7is2hU4vpt
	 oLGfTG0iwB3aKwzcButflZV+mtAJUq6lLnp9rrE3sobgTURN0luS66KIoWZ6ccHH05
	 OEjiv5nxgyD2TEAyL0v+Uifd1MSXGvFzJPuLaXY+PKeSxZqSN4wiYUPEzlQO0Bud/F
	 pAJ4VEyfdR+ankpi8DHBz+OuCyys31VHpukF/7Ce/gHkmEM+vJHQWek60Iz/zYRhB7
	 LwCtQoc4fDIjQ==
Date: Fri, 11 Dec 2026 14:12:12 +0000
From: Mark Brown <broonie@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Steven Rostedt <rostedt@goodmis.org>, Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <64fb6b77-54c3-4b2e-a662-8aae28996e31@sirena.org.uk>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
 <20261210092313.78d1a4a0@gandalf.local.home>
 <20261211041659.GIaxt5O1ddU36UjoUz@fat_crate.local>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="4qABrX7afTOc4xD7"
Content-Disposition: inline
In-Reply-To: <20261211041659.GIaxt5O1ddU36UjoUz@fat_crate.local>
X-Cookie: Never trust an operating system.


--4qABrX7afTOc4xD7
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 08:16:59PM -0800, Borislav Petkov wrote:

> We have an internal Sashiko instance which lets people talk to it and do
> a back'n'forth with it until the patches are ready for human review. I'd =
like
> to have that for LKML too so that we don't need to pay attention to early
> submissions, where the silly stuff still needs cleaning up.

This probably varies with the typical contributor profile for each
subsystem but I do find we often need a design gate early on in the
process.  You see submitters wasting huge amounts of time polishing
something that's going in completely the wrong direction which is
frustrating for all concerned once there is actually human review. =20

I do also see issues with people spending time addressing bogus Sashiko
stuff, usually understandably so due to lack of familiarity with the
area in one way or another.  Sometimes it's issues in the "valid but
nobody cares" bucket (one case was polishing the UI on a debug tool like
it was and end user tool) and people get reasosnably frustrated.

--4qABrX7afTOc4xD7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscBLwACgkQJNaLcl1U
h9Bvmgf/dkfls9tthBHs1br4a6ElRo8mlI3F5X1lmycOgVTm0A+7wnhpLzMhdru3
c6sl9m+bU6cyRizxQOsExiJhqZun+vQos4vDkz6Orm+inBYJmPOsQt3RnxFV0P3W
sxLQ9a17NwFkdrQ67E5ZNx0cs91A03mXuRnEgeK5i2FaTt5C1/UhrcIJQr7EPcry
oUPoHf37H+UMOWCFBg+TLPcqWh+sL2VSwkM1sjfAWzakQl45IBgEUhg8P3nLQITn
2dFVof5Jss4CrjOVy9NCvn6YGwrtggvbrWN+fYTUJqTSEq9PaZ7S+wdKFPXgwnWG
1/pDHvR8MtjQLOGsBzEv0QVj4K3p2w==
=FMFO
-----END PGP SIGNATURE-----

--4qABrX7afTOc4xD7--
