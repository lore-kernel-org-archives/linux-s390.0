Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787992;
	b=bF4jfYdc6HS3YYlqY8RQ5mTEIGEro+a6NKz6z2gBhMkxbHTvb9HwS3YuovwTK5SvbB3N
	 LJM1XGGm7PYtn0PeT/yWluZI1F4YfrFUDmsem67dphjQwqHja4lvYTpV0eVXgUvaBa4X6
	 h/vTuUK/za56/IVrJKxcgp3oxFy0GF2kzxRpAMCO/kxuSGL3FU/Ez+uY/M62zchnrC5tN
	 2BblNnI6UEUOgCqlQ1ID6j9thpa7h7kOPTEKuSrYH5MeyIfO7e5Gxb+se/PEs9jcRzt1L
	 ynIng8dEH5PfSv0OERLuy6P8W88Jt6f8ijSYobrFoSZNWjW8+5y/sdCC50MKBXz9q1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787992;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=46YPEmDZsUNuRfZoUnISebR8cmgaUFbYJYmDvOSXcS4=;
	b=tes5W+V+amCaBp/Ep9IwwZHf+xNJE7Kum/c2BYZc3zCVxzfpBtJO4ecg+BQvXTkaKPU9
	 upIirbtamCsFaVli/dAHJsO9FBfKxhXegTW/7dZ0VVjsfnW1n1DcglGuiskmtbNG39rpF
	 7F6DMhEwgkqfzRLGU1+oDomM/rgRsiqJhNWzbcHKF1aQKQ/Sk+c003gLw3eUTTALJD3af
	 QRwNsZIKsprCyGJsDZT5Q2uMAoVj01QPKOj2euPSHUypqRM2VGSAajKnPEbdHCwUte+3j
	 g/yG5HEW0ucne059EgV5wKqXc+oQCAKLgwFQCaWWh8bTjdLq8Q8JaGHZ/h0Fdd7vebA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guUWzZiB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D53606A31D;
	Wed,  9 Dec 2026 03:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guUWzZiB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9B161F0092B;
	Wed,  9 Dec 2026 03:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787991;
	bh=46YPEmDZsUNuRfZoUnISebR8cmgaUFbYJYmDvOSXcS4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=guUWzZiBwy1lHhndG2cvInfhIGKjiFAzr4E1/UMJlL0vjjODykQw15N1UCtPbAeaT
	 5QeEp9/smqZ678OvFlMc0edmZmKx7d53hF28VWUg681l2q5P3qWxLZnYVyurGx38L9
	 Q/gqbkTpxfEkFuPwpbnQYOQP2d79hfgPM2cvPnenMgKcNjjWkuYRvRtUhm1rpa2+n6
	 9+l+hOdhwUiOGsC1Y/oyPUE8RP1o8QfQU14+f+xF+j8ovk8t5Jk6A7DtR0j6rXdT6i
	 ds/MxGRSnU2y9cR5lw4pMGqno5WnfHuo6zugA/1Jm07qUlQ0fypbsdZt7E40VqewUx
	 YqIaxe4JYlX7Q==
Message-ID: <sashiko-outbox-257990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] mm/mseal: seal system mappings in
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
 Corbet" <corbet@lwn.net>, "Randy Dunlap" <rdunlap@infradead.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, linux-s390@vger.kernel.org, kernel-team@meta.com
In-Reply-To: <2541b1f4ed333c38072c7f25823e039bb3de9ea6.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
 <2541b1f4ed333c38072c7f25823e039bb3de9ea6.1796692823.git.chris@chrisdown.name>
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
Date: Wed, 09 Dec 2026 03:46:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: MSEAL_SYSTEM_MAPPINGS left in security/Kconfig instead of
  mm/Kconfig
--

commit 1ae6a18a11fbbc1eb08ccf84a9b2045140297b6f
Author: Chris Down <chris@chrisdown.name>

mm/mseal: seal system mappings in __install_special_mapping()

This commit seals system mappings directly in __install_special_mapping()
when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, and updates the Kconfig help
text and mseal documentation to include x86 uprobe trampolines.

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

[Severity: Low]
As reported by Lorenzo Stoakes (ARM) on v1 [1], should
config MSEAL_SYSTEM_MAPPINGS be moved from security/Kconfig to mm/Kconfig?

Because this is an mm feature, leaving it under security/ means future
changes to the option (such as its default or dependencies) bypass mm
maintainer routing via get_maintainer.pl.

[1] https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796692823.gi=
t.chris@chrisdown.name?part=3D2
