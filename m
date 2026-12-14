Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292509;
	b=hZtvH0WQhFBxRS4x5YHkfGulg2VzCKMqfbbJTEYEK2jqAwTMgN5XFaA2j/y16v2BScpv
	 qu0mNU/ZJdR3eD0eRv0+41pZ8j8gX+0w6et0zNsjh1aNcipTxHYZ4vJ3f9SZr2bPUeI+G
	 mKYlsageTIAYKakX2MtwFagzrlxjQzAtZ4wYs5AQ03owp+yV8dtpOzPdsss0QXTrhxl6v
	 Apgw78CZc8FkQbZk4P52z+r38QkYOpqvbzcRWubJXFIRroJ3ZEYqhkg3o7IL3E5guH4T7
	 bXUUMQXsNTuoI91YZGav1NPzN68Rdkt3kMdiq/RJCbgrq+x0Xo0NptEvK+03OzxQzwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292509;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3mOy2yMgcZkZDBy8x6i+KWiePxPnzaWHsyPPVSQpExA=;
	b=nxjX4N6wmJJ+Bt8LevrXV3C8Uxs8Uu4qqyO4gZotqnRcLqJGlXvmrAsqSeVMC9oNHRGU
	 YEkjQjyXe9Zj6S1FqzCUmg8n4Yi1fVSRtyaMLKSDc9RH8nJavImTnY++t7wJJoFwbme+r
	 ECt4+GgYpUf5Yx2izC0HsbWPBLauKXe4IPS5o76NdsbFOPd7NmwwZDcnxiYD972+jkZxR
	 39vQ9pDdKITFgtp/zvQZqP25l5srK8UVFSMdFPRY7eh0MUr2v3nkjJ4+Jr8Nm+HvnDjLu
	 zha7/TRlcB/G8ffobuvtZxUkWJ5cyxH5Wfq8mFl02URzTZl379mSuME9gEY7XkqGxHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3p8ERIu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D223E606A31D;
	Mon, 14 Dec 2026 23:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3p8ERIu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CF331F00936;
	Mon, 14 Dec 2026 23:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292509;
	bh=3mOy2yMgcZkZDBy8x6i+KWiePxPnzaWHsyPPVSQpExA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i3p8ERIu/ODxuVq68o1Vlu64mA70H6waofga1wPo8+g3n83AO9LkM48n3KjHXHPcG
	 +Z2L9VB6aIjj2lVua5fOPgZgJvboPn2cB0AD77KubCHYgxMpbJUJGFXsRkFf03EfCn
	 bz0HlHQ29MbJgBVtA6vwVPGVHcVEdUotudsGK1EmseHUkpZUIr8VvhHzWNFDu0VYLe
	 VrRyKnBU0ua1HseGDoWo3DHQ3rsmbLq9xxjeEO6JsxQd9Y80RyVv4mvNgAl2uYDQV2
	 SBDj6qZv/uMQx8S58Erq5OhLS0oOHzaz2MtXUAWaTzWOQg+JL4N4/6wt04qEynCSx9
	 DwK1IJwDBS/bA==
Message-ID: <sashiko-outbox-269650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 03/15] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214233628.2800829-4-irogers@google.com>
References: <20261214233628.2800829-1-irogers@google.com>
 <20261214233628.2800829-4-irogers@google.com>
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
Date: Mon, 14 Dec 2026 23:55:08 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] unwind_user: lookup_vma_elf_base() aborts on anonymous
  PROT_NONE VMA gaps
- [Medium] unwind_user: find_user_eh_frame_hdr() flushes cfi_cache on
  any mm_lock_seq
- [Low] unwind_user: add_user_off()/get_user_word() gate ws=3D=3D4 on
  CONFIG_COMPAT
- [Low] unwind_user: FIFO eviction in find_user_eh_frame_hdr() drops hot
  ELF VMAs
--

commit 68b08e1b79dbc64287b60e8eb69c6bcd688c42c4
Author: Ian Rogers <irogers@google.com>

unwind_user: Support Minimal DWARF CFI user-space unwinding

This commit adds Minimal DWARF CFI user-space unwinding
(UNWIND_USER_TYPE_CFI) to the generic user-space unwinder, resolving ELF
PT_GNU_EH_FRAME headers across executable VMAs and caching parsed
.eh_frame_hdr descriptors per task.

> diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
> index 90ab3c1a205ef..8e2d4193cabf5 100644
> --- a/kernel/unwind/user.c
> +++ b/kernel/unwind/user.c

[ ... ]

> +static inline bool add_user_off(unsigned long base, s32 off, unsigned in=
t ws,
> +				unsigned long *out)
> +{

[ ... ]

> +#ifdef CONFIG_COMPAT
> +	if (ws =3D=3D sizeof(u32) && res > U32_MAX)
> +		return false;
> +#endif
> +
> +	*out =3D res;
> +	return true;
> +}

[ ... ]

>  static inline int
> -get_user_word(unsigned long *word, unsigned long base, int off, unsigned=
 int ws)
> +get_user_word(unsigned long *word, unsigned long base, s32 off, unsigned=
 int ws)
>  {
> -	unsigned long __user *addr =3D (void __user *)base + off;
> +	unsigned long addr;
> +
> +	if (!add_user_off(base, off, ws, &addr))
> +		return -EFAULT;
> +
>  #ifdef CONFIG_COMPAT
>  	if (ws =3D=3D sizeof(int)) {
>  		unsigned int data;
>  		int ret =3D get_user(data, (unsigned int __user *)addr);
> +
>  		*word =3D data;
>  		return ret;
>  	}
>  #endif
> -	return get_user(*word, addr);
> +	return get_user(*word, (unsigned long __user *)addr);
>  }

[Severity: Low]
Should the ws =3D=3D 4 checks in add_user_off() and get_user_word() be gated
on CONFIG_64BIT rather than CONFIG_COMPAT?

On x86_64 with CONFIG_COMPAT=3Dn, gdt_page still installs __USER32_CS, so a
64-bit task that enters 32-bit compatibility mode gets ws =3D=3D 4 from
unwind_user_word_size() and is handled as 32-bit by
find_user_eh_frame_hdr().  With #ifdef CONFIG_COMPAT, add_user_off() skips
the U32_MAX check and get_user_word() falls through to an 8-byte
get_user(), corrupting the upper 32 bits of recovered stack words.

> diff --git a/kernel/unwind/user_cfi.c b/kernel/unwind/user_cfi.c
> new file mode 100644
> index 0000000000000..1716ed80b020d
> --- /dev/null
> +++ b/kernel/unwind/user_cfi.c

[ ... ]

> +	while (steps++ < USER_CFI_MAX_VMA_STEPS &&
> +	       (prev =3D vma_prev(&vmi)) !=3D NULL) {
> +		if (!vma_spec_read(prev->vm_ops) ||
> +		    vma_spec_read(prev->vm_file) !=3D target_file)
> +			break;
> +		if (vma_spec_read(prev->vm_pgoff) =3D=3D 0 &&
> +		    (vma_spec_read(prev->vm_flags) & VM_READ)) {
> +			*elf_base =3D vma_spec_read(prev->vm_start);
> +			return true;
> +		}
> +	}

[Severity: Medium]
Won't breaking on !prev->vm_ops or prev->vm_file !=3D target_file abort
lookup_vma_elf_base() at anonymous PROT_NONE gaps between ELF segments?

Dynamic linkers such as Android Bionic reserve address space with an
anonymous PROT_NONE mapping before overlaying PT_LOAD segments, leaving a
gap (vm_ops =3D=3D NULL, vm_file =3D=3D NULL) between the RO header VMA and=
 the RX
VMA on 64 KiB MAXPAGESIZE binaries.

When lookup_vma_elf_base() returns false here, find_user_eh_frame_hdr()
negatively caches the executable VMA and CFI unwinding fails for it.
Skipping anonymous PROT_NONE guard VMAs within USER_CFI_MAX_VMA_STEPS
would let the walk reach the ELF header mapping.

[ ... ]

> +	seq_valid =3D mmap_lock_speculate_try_begin(mm, &seq);
> +	if (cache) {
> +		if (!seq_valid) {
> +			cfi_cache_reset(cache, /*mm=3D*/NULL, 0, 0, 0);
> +		} else if (cache->mm !=3D mm || cache->exec_id !=3D exec_id ||
> +			   cache->mm_seq !=3D seq || cache->ws !=3D state->ws) {
> +			cfi_cache_reset(cache, mm, exec_id, seq, state->ws);
> +		} else {

[Severity: Medium]
Does keying cfi_cache on mm->mm_lock_seq flush the entire 16-entry cache
on every unrelated VMA change in the process?

Every mmap_write_lock() bumps mm->mm_lock_seq across all threads sharing
mm, including routine brk(), anonymous mmap()/munmap(), and mprotect()
calls that do not touch executable ELF mappings.

In multi-threaded workloads with frequent allocator or thread-stack churn,
cfi_cache_reset() will repeatedly zero all cached entries, forcing
repeated VMA tree walks and copy_from_user() re-parsing of ELF and
.eh_frame_hdr headers.

[ ... ]

> +		slot =3D cache->next++ % ARRAY_SIZE(cache->entries);
> +		cache->entries[slot] =3D (struct unwind_user_cfi_cache){
> +			.vma_start	=3D vma_start,
> +			.vma_end	=3D vma_end,
> +			.hdr		=3D err ? (struct dwarf_cfi_user_hdr){} : parsed_hdr,
> +		};

[Severity: Low]
Can strict FIFO replacement here evict hot core ELF mappings once a task
unwinds through more than 16 executable VMAs?

Cache hits in find_user_eh_frame_hdr() do not record recency, so
frequently hit mappings (such as the main binary, libc, and vdso) are
overwritten every 16 misses in applications with many shared libraries,
forcing redundant VMA lookups and ELF header parsing.

Tracking a u16 second-chance bitmask in the existing padding after ws in
struct unwind_user_cfi_table would protect hot slots without growing the
struct.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214233628.2800=
829-1-irogers@google.com?part=3D3
