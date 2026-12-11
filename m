Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949199;
	b=G20zRM5tBEKq7PWg71gyP4YPcsipaFdIWPSIQ19ojQxa+1ZQzrMuuE5LRyFnXjD7WOkg
	 n0D0NVS/qVF5O4MaGuujb4rRklcGDrZNCM8E7ABN2CFApRMKdxeP7s50W4URZBJKySYHk
	 GXpJ8z58d94z3/Lpgwgltnpuewd+EEeF6j32TUb0sg12hwZCqRYqUZrFwzUZVfVy/nsf0
	 SnD7ZWB7AO2PVZ8aN+Gz32DqQUp6KdycIc3V2uC5+rInDDFV6H467MQrB4jw1G8BbML+5
	 84AS/qWgZfdF09B+nc8f4jrRvLWTiPYhW4K6A/l1QWmFdWnpz74wZEEReHTp4tgGkqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949199;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/G1UeAY/l9W6cFVYSRNB1gFzeVr5lN7EbuScXFwdC/A=;
	b=UfcgARodCSCMUuMZWpGdTEbTGAIW3XLVICdEBBbO2Wk3j6b5O3WQf01V/LFyPtKScEv3
	 nYzuLHRBRWOEThoibseB1uzfV+Jlfa6o6kwsdEhSk2bufW6LKc+7r5Q+/lZYNoV/yjDq8
	 gU6FH8Uso2uMbLGEs/MyInVvZEN1dJ1UQIdFwzE28gv0HSTUa5avEZl3z464uTns/tDKZ
	 agc7cCcKb2ylKnyC0JCQDni66sC7Obqg4nt+4FO09hrbYYbHg7luYeWFtXGG7if+QAgdG
	 8CoHL05uYc7Rc41xSwxP9m9ZRhUvIeZHmBc/bB5zJd3ZUeVuplh3lp+qQcFtAwiNw9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef4Nlw1O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61951606A327;
	Fri, 11 Dec 2026 00:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef4Nlw1O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 359B71F00A13;
	Fri, 11 Dec 2026 00:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796949199;
	bh=/G1UeAY/l9W6cFVYSRNB1gFzeVr5lN7EbuScXFwdC/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ef4Nlw1OFWBHxmUseFDthgl/G9ixLffjCPvwMlS/w2/JuPJ4yuwK7uVCk8ginohR3
	 PX+k9il56oRzj3j/GtJXDIb+tUV0dNjV/P0P087d+jM6v/Dk12Qc8iCHIkrsJRjwoY
	 Wzy89V1T3up6BmiAtHcRyQWMjMeumlXj+5njN0fM4+tOlHMpQMbMwiHSrhMtRrmv7q
	 a31Dxw8LerR0FYbyok1gcavp8+nUG7AuHwMw0VQ14084VcCWSNmUesS/OCP9kmBLdm
	 WSvg9U9UQhsmuxucQuMgEYV+fEjofpTSwhkEOjra3HHagSV6mHCf5SqWlKBwIPvjn4
	 rUkFCOqcU3snw==
Message-ID: <sashiko-outbox-262252@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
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
In-Reply-To: <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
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
Date: Fri, 11 Dec 2026 00:33:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/mseal: config MSEAL_SYSTEM_MAPPINGS not moved to mm/Kconfig
--

commit 68114bf85b3b018e1db3d5bfb4a597289b82bd71
Author: Chris Down <chris@chrisdown.name>

mm/mseal: seal system mappings in __install_special_mapping()

This commit seals all special mappings directly inside
__install_special_mapping() when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled,
so architecture callers no longer need to pass VM_SEALED_SYSMAP.  It also
updates Kconfig and documentation to reflect that x86 uprobe trampolines
are now sealed as well.

[ ... ]

> diff --git a/security/Kconfig b/security/Kconfig
> index f7bf6cdc6229e..a773985726a39 100644
> --- a/security/Kconfig
> +++ b/security/Kconfig
> @@ -57,7 +57,8 @@ config MSEAL_SYSTEM_MAPPINGS
>  	help
>  	  Apply mseal on system mappings.
>  	  The system mappings includes vdso, vvar, vvar_vclock,
> -	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
> +	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes,
> +	  uprobe trampolines (x86).
>
>  	  A 64-bit kernel is required for the memory sealing feature.
>  	  No specific hardware features from the CPU are needed.

[Severity: Low]
As reported by Lorenzo Stoakes (ARM) on v1 [1], should
config MSEAL_SYSTEM_MAPPINGS be moved from security/Kconfig to mm/Kconfig?

Memory sealing is an mm feature, and leaving this option in security/Kconfig
keeps it outside the mm/ MAINTAINERS entries so mm maintainers do not get
notified of changes to its defaults or dependencies.

[1] https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796862702.gi=
t.chris@chrisdown.name?part=3D2
