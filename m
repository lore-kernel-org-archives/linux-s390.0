Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400137;
	b=Ut/ewWBU3f/LafvUdNYdcusVy4DwltFCE2m6I8nmPcxjG2ksE0w3R+Wy0OHlVsxe7go+
	 Rj1nSthb3R8l/uIwla9+vUvD75vT3PIWWj7TL+u4tnXeEK519Np4pdPYVbZvnyp0iX5P2
	 KStkS7XEZj3GAERRKAceN4Dfxkl5l7gep5a8V1kFRmEDWueLhbZ7nteLnf8WXujhxy9Gd
	 mrtwLIP06PfrSyHf3J7LUMt9gLbj63gdxMs9tf9KJffRtdvWg6ELzUhaBGf9ezkcmy4ba
	 F9293ewUIQ+s22EdqS430TjvIGB8pwB9QY5Q8PiRIQkHB4PH86ZstR8oVc42alJT9bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FWbcWON453p2Hgch3zU9nXT4/q0Cc9PkViulEkbjvac=;
	b=h+00e+7Fqcm2DLT7CkUfm4R/gsFy07wnzX5ekre36SuOIktjNOGl/0KLo6Wesy2QL4ql
	 V8bXVR6Alkfx5ag4TjlB2oeb+hkHBfclh+wj/TEcd8R05LEUgo61MSq+3VQBIhT81FZtD
	 RUhbH1dsrhHrfaiXfJW+BDXEZ5oCshpjBmIpBkww3dFKAR4q9SLoMEZHw06Ju2AHYUQPV
	 71Gxtp5E/Rir/H5Xggvz7ntrSgNecEKugkKqcMyVoAqTFFmtK5eBM1uWU30dhKiBCR0Cl
	 F6xavsDKlI0fcYCaC7OqEwY5WryoArpjvI1bXU0hViHMx5yUQdgSw+DAXzNseR963nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BK+1EtCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8CA606A321;
	Wed, 16 Dec 2026 05:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BK+1EtCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C95A1F01568;
	Wed, 16 Dec 2026 05:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400137;
	bh=FWbcWON453p2Hgch3zU9nXT4/q0Cc9PkViulEkbjvac=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BK+1EtCV0NXMWiZD+6ltvAhM9TEfuccPjt9HSjvIrUE7nyDulG/cAEa5W2WRg7J12
	 MCUiukGT+DHiei1ELZ0pxkf/cItTEFC9ykoPlzzBXzU2/7xGNS+ZF/NL2mJ2uePvbR
	 ZO/flSDSnMKhL9IM+kxBgq9Vm0pS3Np2IUvyUldwkOoQKDydZgwseG+rxs4n75OkIb
	 /C2YKIFxPr/wuzZ514CbYEpaF69Yw4p+dN7BH+sXRsehL+0Oo11y1Kr3xur1iKQjO0
	 EskK7DMD3tSgo9VGAyRM09BoFsA6lsh3lObTePVZzzGZ02rnPsb3U3t+rdCXM0eO9R
	 El64xKYjmsm9w==
Message-ID: <sashiko-outbox-272210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 03/16] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216053228.145757-4-irogers@google.com>
References: <20261216053228.145757-1-irogers@google.com>
 <20261216053228.145757-4-irogers@google.com>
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
Date: Wed, 16 Dec 2026 05:48:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] unwind_user: get_user_word() 4-byte read can cross U32_MAX on
  64-bit kernels
- [Low] unwind_user: 64-bit phdr address checks in
  parse_user_elf32_eh_hdr()
- [Low] unwind_user: 32-bit mm_lock_seq wraparound ABA in
  find_user_eh_frame_hdr()
--

commit ca707e2a8526056d4edda55fc805b8242d1bc475
Author: Ian Rogers <irogers@google.com>

unwind_user: Support Minimal DWARF CFI user-space unwinding

This commit adds Minimal DWARF CFI user-space unwinding via ELF
PT_GNU_EH_FRAME to the generic user-space unwinder, including a per-task
mm_lock_seq-validated VMA header cache and generalized frame rules.

> diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
> index 90ab3c1a205ef..16ba2246c38b8 100644
> --- a/kernel/unwind/user.c
> +++ b/kernel/unwind/user.c
> @@ -11,56 +13,242 @@

[ ... ]

> +#ifdef CONFIG_64BIT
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
> -#ifdef CONFIG_COMPAT
> -	if (ws =3D=3D sizeof(int)) {
> -		unsigned int data;
> -		int ret =3D get_user(data, (unsigned int __user *)addr);
> +	unsigned long addr;
> +
> +	if (!add_user_off(base, off, ws, &addr))
> +		return -EFAULT;
> +
> +#ifdef CONFIG_64BIT
> +	if (ws =3D=3D sizeof(u32)) {
> +		u32 data;
> +		int ret =3D get_user(data, (u32 __user *)addr);
> +
>  		*word =3D data;
>  		return ret;
>  	}
>  #endif
> -	return get_user(*word, addr);
> +	return get_user(*word, (unsigned long __user *)addr);
>  }

[Severity: Low]
Can this 4-byte get_user() cross past U32_MAX on 64-bit kernels?

add_user_off() allows starting addresses up to U32_MAX inclusive when ws
is sizeof(u32), and unwind_user_read_reg() does not require base + off to
be word-aligned.

In a 64-bit task executing in a 32-bit code segment with pages mapped
across 4 GiB, an addr in 0xfffffffd..0xffffffff causes get_user() to read
past 4 GiB instead of returning -EFAULT.  Checking
addr > U32_MAX - (sizeof(u32) - 1) before get_user() would prevent this.

> diff --git a/kernel/unwind/user_cfi.c b/kernel/unwind/user_cfi.c
> new file mode 100644
> index 0000000000000..18600554b74b2
> --- /dev/null
> +++ b/kernel/unwind/user_cfi.c
> @@ -0,0 +1,641 @@

[ ... ]

> +#define DEFINE_PARSE_USER_ELF_EH_HDR(bits)				\
> +static noinline int							\
> +parse_user_elf##bits##_eh_hdr(unsigned long elf_base,			\
> +			      unsigned long vma_start,			\
> +			      u64 vma_off,				\
> +			      unsigned long *hdr_uaddr,			\
> +			      size_t *hdr_size)				\
> +{									\
> +	struct elf##bits##_hdr ehdr;					\
> +	struct elf##bits##_phdr phdrs[USER_CFI_PHDR_BATCH];		\
> +	unsigned long phoff_uaddr;					\

[ ... ]

> +	if (check_add_overflow(elf_base, (unsigned long)ehdr.e_phoff,	\
> +			       &phoff_uaddr))				\
> +		return -EINVAL;						\
> +									\
> +	while (i < ehdr.e_phnum && !(have_load && have_eh)) {		\
> +		unsigned int batch =3D min_t(unsigned int,		\
> +					   ehdr.e_phnum - i,		\
> +					   USER_CFI_PHDR_BATCH);	\
> +		unsigned long p_addr;					\
> +		unsigned int j;						\
> +									\
> +		if (check_add_overflow(phoff_uaddr,			\
> +				       (unsigned long)i * sizeof(phdrs[0]), \
> +				       &p_addr))			\
> +			return -EINVAL;					\
> +									\
> +		if (copy_from_user(phdrs, (const void __user *)p_addr,	\
> +				   (size_t)batch * sizeof(phdrs[0])))	\
> +			return -EFAULT;					\

[Severity: Low]
Should phoff_uaddr and p_addr be bounded to u##bits (U32_MAX for 32-bit
ELFs) on 64-bit kernels?

Because both variables are unsigned long, check_add_overflow() checks
against 64-bit overflow rather than 32-bit bounds, and the end of the
phdrs batch is not checked against U32_MAX either.

On a malformed 32-bit ELF header whose program headers cross 4 GiB, a
compat task faults in copy_from_user() and returns -EFAULT instead of
-EINVAL, bypassing negative caching in find_user_eh_frame_hdr() and
causing repeated re-parsing on every unwind.

[ ... ]

> +	seq_valid =3D mmap_lock_speculate_try_begin(mm, &seq);
> +	if (cache) {
> +		if (!seq_valid) {
> +			cfi_cache_reset(cache, /*mm=3D*/NULL, 0, 0, 0);
> +		} else if (cache->mm !=3D mm || cache->exec_id !=3D exec_id ||
> +			   cache->mm_seq !=3D seq || cache->ws !=3D state->ws) {
> +			cfi_cache_reset(cache, mm, exec_id, seq, state->ws);
> +		} else {

[Severity: Low]
Can 32-bit mm->mm_lock_seq wraparound cause a stale cfi_cache hit here?

Because unwind_reset_info() preserves cfi_cache across kernel exits, a
thread can keep a cached mm_seq while other threads in the same mm
perform 2^31 mmap_write_lock cycles and remap a cached executable VMA.

vma_end_write_all() handles wraparound for VMAs via
__mm_reset_vma_seqcounts(), but per-task cfi_cache tables are not
invalidated.

If the thread next unwinds when mm->mm_lock_seq wraps back to
cache->mm_seq, find_user_eh_frame_hdr() reuses the stale
dwarf_cfi_user_hdr or negative entry, yielding wrong or truncated stack
traces until the next mmap_write_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053228.1457=
57-1-irogers@google.com?part=3D3
