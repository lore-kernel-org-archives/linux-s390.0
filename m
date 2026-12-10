Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925099;
	b=waItnjCY8mF5RHVJGiOnlkuEm8S9yOffMz6Ixrtj6w8GfW2O3XFd91XRZDuNhYKgRl5F
	 Sza1Dl9/A9LOT5p2B7VZZ2+5rDM6m4oBocgYFEEjlrSqq7tt1O2Ylz3U+DorISG18m6tK
	 JUXVzqG0rL/A+FLqGhwh2+tu7xhtJ+l9EUyNm3OW/4g66Khz85a2sfdxU2+7WiJLF25ga
	 mkTSnUwDZXD1ouVdZ9yEfqc92qoSya3KQ1Ab5rGT2qJnZj+/cH3ukeQl09BS9+Paun0lR
	 XzQ7yFe3B+kom0LZ1cY00gjukwlYMEzYsMChGsHBB4cQ4WkEJBzB3f9kNcUtTiqW6Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iKWbWPlheyr6Z2engGwcB6t6an5GQuJbLLwNJq2gNoU=;
	b=jNpl4nvyHXTFH6IR/IlLt5LsR8srmF7+kYxV32LDP1WZ73jv097DcbnFfLjEXJspEwZV
	 RSHK5arElwT6XQctxz8jpEX+Oizjfm57ylBno/HPW+/cQhZBHoA0Png5zXzPSSaFRKFU6
	 ikF1eyiF272ipHvjZciglXP5JmTw9ANxTk47Fykx/wS+DrtQxAukZgl7lVMuDnd5/RHhe
	 4luGSuXQi4Bf8d7xksD1oVJQUToXxM9BJzO9jnjCtiYVTYXx+8C+RdD5zsjdsivNPkFSt
	 TsHU2FJmYVDLpzxQgy9jQmt0LG3Ci8gfvT1L2wwtJYGtGz7k3XMFbJRmEQqYbcXIdPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGKWOAoQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C97606A31A
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGKWOAoQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EEE11F0092B;
	Thu, 10 Dec 2026 17:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925099;
	bh=iKWbWPlheyr6Z2engGwcB6t6an5GQuJbLLwNJq2gNoU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lGKWOAoQuv5c3kk5UEWSxC6JJU83ugaDhSsemoxjcd5Mn1wUzQ2cvo2pj3vPvijKx
	 gGhqOIqn9FhpeQNrUTHZKfB27PI8dIFVLd6/ItnhNwBYKly/xgTE+ARW8Tnlf1EwhN
	 eKhCxIEQHyDSx0IQ2DgWuFE8IxlRW6lsLyEqE402PRCt/q1xgXC0BLraR62KelK/UY
	 s+avePH350jf/ZnlNqDXeSmCyF/ckRuCZTAdMouvbZoM6oNOxAZ2x1s/vQB9s1ZJbJ
	 I+89yRoSD3mj3kqkwUEd/J3n0/A5ZERGYoSzw+re6vfR77GvtId5gnwLhMFTZ9Sca1
	 IvGRxDbL4+cfQ==
Message-ID: <sashiko-outbox-261786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] s390: Use static call trampolines
 unconditionally
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210172735.355391-3-hca@linux.ibm.com>
References: <20261210172735.355391-1-hca@linux.ibm.com>
 <20261210172735.355391-3-hca@linux.ibm.com>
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
Date: Thu, 10 Dec 2026 17:51:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] s390: race skipping text_poke_sync() in
  arch_static_call_transform()
- [Medium] s390: unconditional HAVE_STATIC_CALL adds XDP trampoline
  overhead
- [Medium] s390/static_call: unnecessary text_poke_sync() IPI when
  patching literal
--

commit 5a6b83f284a073bf43ac393d14db51fc939a42b4
Author: Heiko Carstens <hca@linux.ibm.com>

s390: Use static call trampolines unconditionally

This patch unconditionally selects HAVE_STATIC_CALL on s390 and patches
static call trampolines to direct jg branches at boot when facility 85 is
available, falling back to indirect literal updates otherwise.

> diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
> index 2cfd7e60e2001..3a9e29439d6c5 100644
> --- a/arch/s390/Kconfig
> +++ b/arch/s390/Kconfig
> @@ -264,7 +264,7 @@ config S390
>  	select HAVE_SETUP_PER_CPU_AREA
>  	select HAVE_SOFTIRQ_ON_OWN_STACK
>  	select HAVE_STACKPROTECTOR if CC_HAS_STACKPROTECTOR_GLOBAL
> -	select HAVE_STATIC_CALL if CFI
> +	select HAVE_STATIC_CALL
>  	select HAVE_SYSCALL_TRACEPOINTS
>  	select HAVE_VIRT_CPU_ACCOUNTING
>  	select HAVE_VIRT_CPU_ACCOUNTING_IDLE

[Severity: Medium]
Does selecting HAVE_STATIC_CALL unconditionally regress XDP receive
performance on s390?

When CONFIG_HAVE_STATIC_CALL is enabled, __BPF_DISPATCHER_CALL() in
include/linux/bpf.h switches from a direct bpf_func() call to
static_call(bpf_dispatcher_xdp_call)(), which starts at
bpf_dispatcher_nop_func().  Because s390 does not override the weak
arch_prepare_bpf_dispatcher() stub, bpf_dispatcher_update() always bails
out with -ENOTSUPP and never installs a JIT dispatcher.

Every incoming XDP packet in bpf_prog_run_xdp() then goes through the
static call trampoline and out-of-line bpf_dispatcher_nop_func() before
making the same indirect bpf_func() call (adding a second indirect branch
or expoline thunk on machines without facility 85).

[ ... ]

> diff --git a/arch/s390/kernel/static_call.c b/arch/s390/kernel/static_cal=
l.c
> index eee3592def7b6..c6e5ca2866b57 100644
> --- a/arch/s390/kernel/static_call.c
> +++ b/arch/s390/kernel/static_call.c

[ ... ]

>  void arch_static_call_transform(void *site, void *tramp, void *func, boo=
l tail)
>  {
> -	struct insn_ril *insn =3D tramp;
> +	struct insn_ril insn, *lgrl;
>  	void *literal;
> +	s32 ri2;
> =20
> -	guard(mutex)(&text_mutex);
> -	literal =3D tramp + insn->ri2 * 2;
>  	if (!func)
>  		func =3D __static_call_return0;
> -	s390_kernel_write(literal, &func, sizeof(func));
> +	scoped_guard(mutex, &text_mutex) {
> +		if (!cpu_has_seq_insn()) {
> +			/* lgrl follows brcl nop, its operand locates the literal. */
> +			lgrl =3D tramp + sizeof(struct insn_ril);
> +			literal =3D (void *)lgrl + (s64)lgrl->ri2 * 2;
> +			if (*(void **)literal =3D=3D func)
> +				return;
> +			s390_kernel_write(literal, &func, sizeof(func));

[Severity: Medium]
Does the !cpu_has_seq_insn() branch need to fall through to
text_poke_sync()?

Without facility 85, no instruction is modified and only the 8-byte
.rodata literal loaded by lgrl is overwritten via s390_kernel_write(),
which already runs sync_core() locally.  Falling through triggers an
unnecessary all-CPU broadcast IPI via on_each_cpu(do_sync_core, ...) on
every static call target change, such as tracepoint_update_call().

Returning right after s390_kernel_write() here avoids the IPI and keeps
text_poke_sync() limited to the instruction-patching branch.

> +		} else {
> +			/* jg is within an aligned doubleword: atomic update. */
> +			insn =3D *(struct insn_ril *)tramp;
> +			ri2 =3D (func - tramp) >> 1;
> +			if (insn.ri2 =3D=3D ri2)
> +				return;
> +			insn.ri2 =3D ri2;
> +			s390_kernel_write(tramp, &insn, sizeof(insn));
> +		}
> +	}
> +	text_poke_sync();
>  }

[Severity: Medium]
Can releasing text_mutex before text_poke_sync() let a concurrent
static_call_update() return before remote CPUs have synchronized?

Because s390 selects HAVE_STATIC_CALL without HAVE_STATIC_CALL_INLINE,
__static_call_update() only holds cpus_read_lock(), so unserialized
callers like sched_cgroup_write() -> __sched_cgroup_mode_update() can
enter arch_static_call_transform() concurrently:

CPU0                              CPU1
arch_static_call_transform(B)
  lock(&text_mutex)
  s390_kernel_write(tramp, ...)
  unlock(&text_mutex)
  <preempted>
                                  arch_static_call_transform(B)
                                    lock(&text_mutex)
                                    insn.ri2 =3D=3D ri2
                                    unlock(&text_mutex)
                                    return  <-- remote CPUs unsynced
  text_poke_sync()

CPU1 returns before do_sync_core() has run on remote CPUs, leaving them
able to execute prefetched instructions targeting the previous function.
Keeping text_poke_sync() inside guard(mutex)(&text_mutex), as
arch_arm_kprobe() already does, closes the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210172735.3553=
91-1-hca@linux.ibm.com?part=3D2
