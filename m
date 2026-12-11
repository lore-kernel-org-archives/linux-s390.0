Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949203;
	b=PaQX3Cx+LA/oO0Je8WdT5Ym5fop7k5v/RFJ9piCYGQtoARzUbSS/gaJRQNQYawBFOAVM
	 kg3RLA+UmZoNGb73+CLtdBxKSLXeFEin93v/PDsebYHuON8FmM8avUs0CbvgaSq3WE69E
	 wvIOBFuFdd2frEaaaLJaC9uxg9E/xdy3pVgB4mJS8lUY1+5wdhMxPq9OLzsiySfGLmLsx
	 NZlpPmYesxJh8sTRaAcKAKO6g6+xUDUccDe8+5RmOD+ypKFyBWNEe+9uq3GX3SwCjQyHN
	 8KYPd7P6Ar17JwifFl8LRTvLIKgPgAm3GUovqPx48frtKqEaZDRDmuoqHnJqQo3RCoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8lr2YRgAqPF5FFPYys32aKJcTyZE+FVs7R4f9ja8Qqs=;
	b=x1n7LMVm1BBtYhGnW4FnWn49D9pB0YedCLM/1OwsPvsjrqf25RpcYeeVGElKMtELAg7A
	 wn9Kd5UJ9+C78+gLWwvMlA0TyocUirGNdq+ygGNu92kxbPsysNA9JcN/tMjH7AhhvRfCW
	 fnQZfaZdq3K/Z8aPK3rqNELeTvIlcwzxqvoSMEcP4r3YBZW3MdOos9CYYRr9gzf2r57vN
	 DqXonozSMHUP4iMm8YsSjVSnkhJh/oG7iq3t1EpwS++U3XH2ldoLklKwC5FjViRfp/XKY
	 3b0mFu4ziGsHniz7XR0PnxarYwIgnzUG5Q8/RkJDYLeSY0uC63J7nJHlhfyLk4IKB7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAyLD7F0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29338606A325;
	Fri, 11 Dec 2026 00:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAyLD7F0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E9891F0092B;
	Fri, 11 Dec 2026 00:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796949202;
	bh=8lr2YRgAqPF5FFPYys32aKJcTyZE+FVs7R4f9ja8Qqs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NAyLD7F0pG47aTsSmdiivmzM6FzZVZzTy50nLgRWt4Fz1vWnKCyTu/YFpI2pUKHcn
	 kF1lXOWU9Qz6DivJ+poHfTX3B+O0GLn1q0wOMTzfD5YbYPz7Ukmm/kt2v3DVHqAk2V
	 OA0B3i7dSW2vQRmgysOa7RqIC2UEOTQvwRzb4k2iCYMOoIDOkKj9qEqu8maaFq5Zcy
	 0aiJ/gAsJeoOjVwyg5jp+IZQQS+L/1XcvujoK04K2Oo9FU+SkLih2aafEMIiIRZE3q
	 P2E1hVdm5Fqzj7jEYb6oKGmYjDNQZorLv5JMfQtf0o+ef4VMdJp4T+6Ex2MReFgYoX
	 mf4RK9Mv3s3PQ==
Message-ID: <sashiko-outbox-262254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot
 parameter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Andrew Morton" <akpm@linux-foundation.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Lorenzo Stoakes" <ljs@kernel.org>
Cc: "Jeff Xu" <jeffxu@google.com>, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Jann Horn" <jannh@google.com>, "Pedro Falcato" <pfalcato@suse.de>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Kees Cook" <kees@kernel.org>, "Andrey Vagin" <avagin@gmail.com>, "Alexander
 Mikhalitsyn" <alexander@mihalicyn.com>, "Shuah Khan" <shuah@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Jiri Olsa" <jolsa@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, "Andy Lutomirski" <luto@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Huacai Chen" <chenhuacai@kernel.org>, "WANG
 Xuerui" <kernel@xen0n.name>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Sven Schnelle" <svens@linux.ibm.com>, "Vincenzo
 Frascino" <vincenzo.frascino@arm.com>, "Paul Moore" <paul@paul-moore.com>, "James
 Morris" <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Randy Dunlap" <rdunlap@infradead.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, linux-s390@vger.kernel.org, kernel-team@meta.com, "Jiri
 Olsa" <olsajiri@gmail.com>
In-Reply-To: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 00:33:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: config MSEAL_SYSTEM_MAPPINGS not moved to mm/Kconfig as
  requested
--

commit 2a2cff167022c4cdb16d140223d77ee42eac70f3
Author: Chris Down <chris@chrisdown.name>

mm/mseal: add no_mseal_sys_mappings boot parameter

This commit adds the no_mseal_sys_mappings early boot parameter to disable
sealing of system mappings at boot time when CONFIG_MSEAL_SYSTEM_MAPPINGS
is enabled, and drops the !CHECKPOINT_RESTORE Kconfig dependency.

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html [0]

> diff --git a/security/Kconfig b/security/Kconfig
> index a773985726a39..3af1b94665fbb 100644
> --- a/security/Kconfig
> +++ b/security/Kconfig
> @@ -53,7 +53,6 @@ config MSEAL_SYSTEM_MAPPINGS
>  	bool "mseal system mappings"
>  	depends on 64BIT
>  	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
> -	depends on !CHECKPOINT_RESTORE

[Severity: Low]
As reported by Lorenzo Stoakes (ARM) on v1 [1], should config
MSEAL_SYSTEM_MAPPINGS be moved out of security/Kconfig and into mm/Kconfig?
Leaving it under security/ routes future changes to this option, such as
altering its dependencies or default value, to the security subsystem
maintainers instead of the memory management maintainers.

[1] https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796862702.gi=
t.chris@chrisdown.name?part=3D4
