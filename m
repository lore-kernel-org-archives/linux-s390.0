Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874198;
	b=0kTH4zoZB1+DG0RXK2FWXkT4YM1IYoEQg39X9mivUYu1jtvp0FbpPZmTlgC4FisQzNHI
	 jH4d3YF/dBon38kp7lUG8iWd119qERqaOEnxCYg4tQbZV6K+fvtg0x7/Cm/QxzA05Zgma
	 tIMvY0SML3IMn6Rm2XbXRbe/I/G1mFd9rJcZampZ13jB0/HIq7+/cTjsfFeSj3fKuFnhb
	 nGYU9epVuJBKOdKn5G5wbtpsls1nF4nj0NsUVojmMKLqbBz5dKB/bGArM+F42CIMM8aZD
	 PSbTxN7K1JyFyWimlyO1VkPxRigzbPHbcGtEFIVxbLC/q94zXmxAGPM0R84oOaXguuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874198;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G59JZMReQhlB1vl4+iWUY0vepKippI75zxMbflgRD7k=;
	b=c+8tyYjJgdwJHvBZ4+iW10YdkSIkxk5tjupeXmjCuLWd2/5g7X18QO7XN+O2A85uelbP
	 DBQlFXtKZkPzAKS53ThmV9zYBg+G+AtPegzLITgFPeF9vvj8o4CQKJfnSdfk8TVj2ubYk
	 DO8y1VErSywSpacXywmN05lal0NPyPOOEYyE8pJH3Yq0Z4p75vTivqvdpYVC/xgoSj6s+
	 IyKX6IlmlVxc2RDdtPtWNlXDVXHXCxpV2OqHwIhApqefjiWCeGnbfyUampMdnB6rTzlTB
	 6AUOa21XaqxE4ra/EfN/UtYGRGalHd1ryOIN0b1oTUtsRkbPnFQbOmsexd2hcdgCBRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8b6o3V2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6622607919D;
	Mon, 21 Dec 2026 17:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8b6o3V2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565F61F000DA;
	Mon, 21 Dec 2026 17:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874198;
	bh=G59JZMReQhlB1vl4+iWUY0vepKippI75zxMbflgRD7k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N8b6o3V2HvePCKv8wlWfZcq3YRhyK1QOFtVdQtz+To3u49pfgV79nFg8hjCs5IYXc
	 fk0s4GboAqyaCdAMEim8Nf6SAvpIofF4edLFY2yag5YJmyI3issp0JOZEzp9SQB09+
	 QI7vIuzBbhqJWFYgqkBGwfCmwFqbyG69Mw0yVgvh/J4ogdkG77yvUu+HZmzecVS25G
	 tcY82Xk8bYQ/zv/AC69Ha0rsyJXr67bfRKjx/OqBScI+i0Vv4VJySdemYvdPK6hO4x
	 EghGagAzzKliWFkXK55g4zj+bTIYCP8If3bPViP0PMCZxzo3QUlhDi0sNO61gF4kWN
	 LgsPIRgCfeH3Q==
Message-ID: <sashiko-outbox-282073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/5] mm/mseal: seal system mappings in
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
 Olsa" <olsajiri@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Mark
 Brown" <broonie@kernel.org>
In-Reply-To: <212de1ec48fba19e9e4ecad374fd2fdbe263ec7d.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
 <212de1ec48fba19e9e4ecad374fd2fdbe263ec7d.1797787473.git.chris@chrisdown.name>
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
Date: Mon, 21 Dec 2026 17:29:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: __install_special_mapping() passes 64-bit VMA_SEALED_BIT on
  32-bit
--

commit 2ac592477e30d204750d79657260ba50a346d585
Author: Chris Down <chris@chrisdown.name>

mm/mseal: seal system mappings in __install_special_mapping()

This commit moves system mapping sealing into __install_special_mapping()
using a new mseal_system_mappings() helper, and adds a no_seal flag to
struct vm_special_mapping so the x86 uprobe trampoline remains unsealed.

> diff --git a/mm/vma.c b/mm/vma.c
> index da7f3b077007c..d433b73252fa0 100644
> --- a/mm/vma.c
> +++ b/mm/vma.c

[ ... ]

> @@ -3718,6 +3718,8 @@ struct vm_area_struct *__install_special_mapping(
> =20
>  	vma_flags_set_mask(&vma_flags, mm->def_vma_flags);
>  	vma_flags_set(&vma_flags, VMA_DONTEXPAND_BIT);
> +	if (mseal_system_mappings() && !no_seal)
> +		vma_flags_set(&vma_flags, VMA_SEALED_BIT);
>  	if (pgtable_supports_soft_dirty())
>  		vma_flags_set(&vma_flags, VMA_SOFTDIRTY_BIT);
>  	vma_flags_clear_mask(&vma_flags, VMA_LOCKED_MASK);

[Severity: Low]
Can passing VMA_SEALED_BIT to vma_flags_set() here cause an out-of-bounds
bitmap access on 32-bit builds?

mm/vma.c is built on 32-bit CONFIG_MMU kernels where vma_flags_t is one
32-bit word, while VMA_SEALED_BIT is bit 42.  Because
mseal_system_mappings() is static inline, mk_vma_flags(VMA_SEALED_BIT) is
instantiated on 32-bit and indexes one word past flags.__vma_flags.

Although CONFIG_MSEAL_SYSTEM_MAPPINGS depends on 64BIT so the branch is
dead at runtime, this violates the mk_vma_flags() bounds contract and can
trigger -Warray-bounds warnings or static-analysis failures on 32-bit.

Defining a CONFIG_64BIT-gated VMA_SEALED mask (falling back to
EMPTY_VMA_FLAGS on 32-bit, like VMA_DROPPABLE) and using
vma_flags_set_mask() would avoid passing bit 42 to mk_vma_flags().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797787473.gi=
t.chris@chrisdown.name?part=3D3
