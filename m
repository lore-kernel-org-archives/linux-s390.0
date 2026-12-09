Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787995;
	b=tjPr+7lD56enodleljN73CyCQ/cVmsH9k0rMASvbl3QOigDfUk9FvK19E7atCeR2dfiF
	 cFOoV8U69ehhLiZLRo14u48UuDB630sIdqWU2T5w63LWAJyD0Or/iXuL923oH3Qj6KbmY
	 9FgDpE9IwTK20Mt5LUiqvKOimG/V8ZBepcRhS5xdX1xtBFlJ7ateGoZICnKWazQn+I/Ox
	 fojHcWTI5/pi2Ytne6bv0SnGCHspFibjptBUbTOxg8ACshRiB5zaqK0aVJDvPJCUJJZ0O
	 67vXV6ieJ7poE8RzkgnoCuOdWRGgn2Uyvok2N8vZ1yEsAkbLMP1RMPiIN+awtyom9dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787995;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yU61pmG8ex/u3JnN7mereQeWzuvY4A4jPA5R3gb2VLU=;
	b=udMvwNRcJvTAj3x0hZJgeUmPUTxEUfoE8k585MKSpffyIo9fVyMAfFP6DRx5IKd/oPZ3
	 hG0Ue+IjkE0VHL81TnGwelMTV3iAnpn4dsTbKUdDBxAPQw+YLgduQQEhco0Ti6lnmKf2V
	 UCMtrJxBtSvOe9yA8SRKUaxKbL3NohOGDwAmmlqbWMjLVIsZ7GcOUfaT5ggsKnAbzyfDM
	 iDZJ3UBNsozZLaH2kddKCeEEBGr9S6DrSpPzLcKs3fR9ifeEcnvMG619q7fXptKprlsjJ
	 oXDhmg8AbxzG3cnXEBzxfllibHJfIrAHcg7xCgmVPPfwhuBfpQ1or4yOrlviv5SrZwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTbGe+KO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3573606A31D;
	Wed,  9 Dec 2026 03:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTbGe+KO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DDE21F00936;
	Wed,  9 Dec 2026 03:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787994;
	bh=yU61pmG8ex/u3JnN7mereQeWzuvY4A4jPA5R3gb2VLU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nTbGe+KON9BzSBu8wZ3T8htyrt4FAXDHRW5ILeVVZFUht34wC2R6pAC9T8nQwnRn3
	 MrdqncUgxbpReyYetMkN0q9f5F3Bqsj/Ko8HZIyyL0cYX839Sn6oeBZ+mYkpA8kD/q
	 1WDaOkD3Srh9eXRLKA9sBqqnbm+4ogU/S8oe7Vnubt5EtnZyDxFEBMMRtXpGNo/Lqo
	 ZYaDzzEF3O9fLztRY4FkQz82HIZiCl2cFoEkVrgmEqv8P8bik1c14L5zI6a0kyAmNj
	 qDzRoikmpLGh2mRAzApQMCn9izuEI1y0MzzYQn7SS+meaYA3DPgYOcaviBK+QZhDag
	 mD+bob/6AdaQA==
Message-ID: <sashiko-outbox-257992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] mm/mseal: add no_mseal_sys_mappings boot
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
 Corbet" <corbet@lwn.net>, "Randy Dunlap" <rdunlap@infradead.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, linux-s390@vger.kernel.org, kernel-team@meta.com
In-Reply-To: <fc20abc860f63154161465bcb7b0185ec90e1f59.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
 <fc20abc860f63154161465bcb7b0185ec90e1f59.1796692823.git.chris@chrisdown.name>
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
Date: Wed, 09 Dec 2026 03:46:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: config MSEAL_SYSTEM_MAPPINGS not moved to mm/Kconfig as
  requested
--

commit 60faaf4831be72ec33f56c155b3e89186b766dd4
Author: Chris Down <chris@chrisdown.name>

mm/mseal: add no_mseal_sys_mappings boot parameter

This commit adds the no_mseal_sys_mappings early boot parameter to disable
system mapping sealing at runtime when CONFIG_MSEAL_SYSTEM_MAPPINGS is
enabled, and drops the !CHECKPOINT_RESTORE Kconfig dependency.

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html # [0]

> diff --git a/security/Kconfig b/security/Kconfig
> index a773985726a39..3af1b94665fbb 100644
> --- a/security/Kconfig
> +++ b/security/Kconfig
> @@ -53,7 +53,6 @@ config MSEAL_SYSTEM_MAPPINGS
>  	bool "mseal system mappings"
>  	depends on 64BIT
>  	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
> -	depends on !CHECKPOINT_RESTORE
>  	help
>  	  Apply mseal on system mappings.
>  	  The system mappings includes vdso, vvar, vvar_vclock,

[Severity: Low]
As reported by Lorenzo Stoakes (ARM) on v1 [1], should
MSEAL_SYSTEM_MAPPINGS be moved out of security/Kconfig and into mm/Kconfig?

Memory sealing is an mm feature, and keeping the Kconfig entry in
security/Kconfig means future changes to its defaults or dependencies are
routed to security maintainers instead of mm maintainers, who track
mm/Kconfig in MAINTAINERS.

[1] https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796692823.gi=
t.chris@chrisdown.name?part=3D4
