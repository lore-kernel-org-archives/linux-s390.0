Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928009;
	b=bM1tQbxVm+c44G45Y/TafA5RkHUtJo5Vr+DhrWzV0mJquZH0yDGZoV+2299+GlkGQiKt
	 2UYtDbExSSwoyE+U+r/PeNG7aNNwujqUvph8mTTJs8om0/vv9ayTKbrQiv/3ybg6/xV8e
	 cCgVwjdIPkkGz8wH/MTb+U5NgMNiWJgSBKA5GMlpIH9dmFSpCZpKd9Q/LwSjpUW7ndrX7
	 Xiut/i2isv6dDr6bLW5XJUAgtWwu/v+1SgmzjQRWHkHZ3WEAjUk9o6YfMAARVboEg8S/G
	 bNfPp8vX7R+H5BZ65/ujogj9Aqrre+l8AVIncVPFcI2cZkARWx9LzHJrLz54NdNIxAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928009;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cVBp+9QY5TydhvyQsDSbPcnZ7QAcNc6Mka1JrFnEykk=;
	b=QJdJe4Vpt/OMXia8NABjKAzKNzeitZHYLHwOKiqKRkTHHCiL3V45B7rFJA+kEEjhFZH3
	 ecTXpiaJmPfsA11ss3ClD0lt9+YWi+K9FR+m4OHPbD+HjEvaVy4+CDNohAeYUP43TIV5w
	 GhlNLHO9q8tY+lE2hSFFeyL7Cn94q8xa7Fafm8piG5ja+DPh4Pn744eU5SxaSX5w1/Stz
	 +H9QkHe/w8bfdIIu3FwPPKiGMxulxOWuFRBi7rraeT6VlrkhU/1FaxJq8OQYW6ErUcmL0
	 qvKAiwFm7Si2sdQD2km8ijRpvRQo/78nH8mgEpdDBhLCMT/IMBpzZLCIJZ8gLZ5L5RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOv7nX3t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01192606A31D;
	Thu, 10 Dec 2026 18:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOv7nX3t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09E6C1F0092B;
	Thu, 10 Dec 2026 18:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928008;
	bh=cVBp+9QY5TydhvyQsDSbPcnZ7QAcNc6Mka1JrFnEykk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NOv7nX3tJhDgzR8BF5jPD0aMKoCRgrkRHRBC08bXtuujEr6xmhU5O3KoWwNhasJwc
	 5JvdHI7DO0DysF0A8ja12ReodzYU6DprsU6PsKdHHyR2QjDxFoKNReTtosGAEMiTOu
	 /+o/GLARgPWCUfH5GnCeWSfcML5340C3+EVmSKdEDPuh7bieEd+tOgNff5iGg1wisH
	 Rkju6s7GL8koEy+25x2AAoPjoMDC7u7A7adojXZHlLTLYIDqz8n5ejUD7qDWDxSQ+j
	 27YLdkH5eqk0/MzEFjhbhJKxAQv6sVsj1F7QU1tYVjch7c6YR9boYUbp376OQnhHN8
	 Ju8j+hRgttR6A==
Date: Thu, 10 Dec 2026 18:39:47 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Jiri Olsa <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org, 
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <axrwVvcMM0ROzTFG@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>

On Wed, Dec 09, 2026 at 07:32:54PM -0500, Chris Down wrote:
> If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> trampoline it has just created. The next patch seals all special
> mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> uprobe trampolines, and then this do_munmap() would fail with -EPERM
> and warn a second time.
>
> Nothing is really leaked if the trampoline stays mapped, since

Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
whose whole raison d'etre was to eliminate a leak.

And this seems contradictory to the documented requirement of mseal sysmap (even
though it's already incorrect in practice) that you're not allowed to remap or
unmap special mappings over their lifetime, but here you now are in fact doing
that and just hiding the error?

That seems broken?

> get_uprobe_trampoline() reuses any existing trampoline which is in
> reach of the probe. The failed optimisation has already warned as
> well, so let's just drop the warning on do_munmap().

But the warning is now a direct product of this not being sealed?

This feels like a lazy fix - honestly I think the series must actually establish
the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
to unmap if you really want something sealed, or if it's sensible to unmap, then
don't seal.

>
> Reviewed-by: Jeff Xu <jeffxu@google.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  arch/x86/kernel/uprobes.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
> index fc07bcd0f462..f3e99ec2c635 100644
> --- a/arch/x86/kernel/uprobes.c
> +++ b/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
>  		return PTR_ERR(tramp);
>  	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
>  	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
>  	return ret;
>  }
>
> --
> 2.56.1
>

--
Cheers, Lorenzo
