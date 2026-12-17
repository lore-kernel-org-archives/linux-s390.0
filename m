Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487737;
	b=LSO9rGyLUVoeF1w+xKq3/xirBwgL3CV2SCblPziaC43ayDWW65v8x5hHKIFNgs7jhcWK
	 V3mIN56ngtKJy75Nw9bEOYg0fScLrQxehwKDguoPFyn+v0tN+xtSDCDE5kTcKqD6WJ6Sb
	 rEmrbwbYPlMYY4y2vlX214KCryEypiV0+TQYulgxpVLN5K2XV7v+3MkVejnZcYryUNwep
	 RaK9GWRyDuXmAwmSk0C8RCyO8I9CKu0KEW6k3b0T7ohue6MEFv29TdYr4nMiNSyYE/I3a
	 NCw937wKMUIj7KjxiGCqnhXAR2pskz98ea26DMrRJMTToCDTjyRz7W2nM06PvMgDH6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z9O+7b5Mez9wlMg/7errWZDGRCjBxlW5w+zUCRiuUck=;
	b=kxgwriW2BwjyW3Gn01WXtW7iCw442KD2yOnQi31Qy/LuDXYCjqfy2x2zdPORhMV7pLii
	 FYxgGwW0Evf0m0Lmbg8Yw3RoIjQIy3vYyINAolB6ojymUw8n7ta3tIbva7MMyzUdU/go2
	 k0QQFCSVLWmCM3o3Y88DEvzbjvy+yE/gCStslVIQDjNOHK4nWqmmoTgJtNBPJX/vOWnRl
	 wAeNuxcNXU9saADYvYp9sm5/D2v/Wgwyh6ZdwMe4jO00kIyI68/8OCB/X1T2kbo+x/Qp1
	 2VFA6mLeTwFfpX3jFIP3aTd5Q3OUmqK1jX4qq/FzL57z1Vm1giOAYWOJ6mEwRGG/wbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPcDIBY3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1294606A31D;
	Thu, 17 Dec 2026 06:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPcDIBY3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15F471F00936;
	Thu, 17 Dec 2026 06:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797487737;
	bh=Z9O+7b5Mez9wlMg/7errWZDGRCjBxlW5w+zUCRiuUck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WPcDIBY3oZjIRPljwT2JrohOlQisIBs3iFTTfThmX3Z5fpKcvsm/8EDqWBU8lTPGC
	 PlVoGcHH6tUbpBSJxuLdv1/DrLt9Ri58gQ5PJW5PDMPOfAIJJW4ABsRZACGlB44/LM
	 QE/XSxFz06fharRtBT/j9sBzrc+yKVMVEoOoO7xc2DcCaxGM5LraRNuJD/G1+5CXlv
	 czI3K/vPBFQs1oo9T++nmTSEt6WqMmGh2Lrh/s4O+NT7F6sATxywymbpA8gfC9izID
	 9+Ttkut7YoJIg0QJk5G29Gsg/F7JWuIoaDR7z2XVwEi80xzpmKxHfs8SXz6iwr8nM8
	 qu8bVxQ2ofjjQ==
Message-ID: <sashiko-outbox-274597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v6 13/15] selftests/perf_events: Add Minimal DWARF
 CFI deferred user unwind test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261217054630.1711222-14-irogers@google.com>
References: <20261217054630.1711222-1-irogers@google.com>
 <20261217054630.1711222-14-irogers@google.com>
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
Date: Thu, 17 Dec 2026 06:08:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/perf_events: i386 stubs fail when
  CONFIG_COMPAT_32BIT_TIME is off
- [Low] selftests/perf_events: struct perlasm_timespec is undersized
  under x32 ABI
- [Low] selftests/perf_events: unwind_user_cfi omits kselftest_harness.h
  isolation
--

commit b7f4c28ddb35a06bf86454b4fcc0caf25e4aca5c
Author: Ian Rogers <irogers@google.com>

selftests/perf_events: Add Minimal DWARF CFI deferred user unwind test

This commit adds the unwind_user_cfi kselftest under
tools/testing/selftests/perf_events/ to exercise deferred user-space
DWARF CFI callchain unwinding across SP-based, VLA, stack-realigned,
shrink-wrapped, anonymous RX JIT FP-fallback, and x86 perlasm leaf frames.

> diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tool=
s/testing/selftests/perf_events/unwind_user_cfi.c
> new file mode 100644
> index 0000000000000..217bf2051fd82
> --- /dev/null
> +++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
> @@ -0,0 +1,792 @@

[ ... ]

> +#include "kselftest.h"

[Severity: Low]
Should this test use kselftest_harness.h with TEST()/FIXTURE() instead of
raw kselftest.h?

All four existing perf_events selftests use kselftest_harness.h, and
kselftest.h recommends using it when possible.

Running the CFI+JIT stub chain and the x86 perlasm assembly stubs
sequentially in one unisolated main() before ksft_set_plan(2) means a
fault in either low-level stub aborts the binary before emitting a TAP
plan or reporting the other subtest.

[ ... ]

> +struct perlasm_timespec {
> +	long tv_sec;
> +	long tv_nsec;
> +};

[Severity: Low]
Is struct perlasm_timespec undersized for the x32 ABI?

Under x32 (__x86_64__ && __ILP32__), sizeof(long) is 4, so this struct is
only 8 bytes wide, while common x86-64 syscall 35 (__NR_nanosleep)
dispatches to sys_nanosleep() expecting a 16-byte struct __kernel_timespec.

get_timespec64() then reads 8 bytes past the stack local ts in
cfi_perlasm_ind_caller() and cfi_perlasm_reg_caller(), causing the perlasm
subtest to either fail with -EINVAL or hang on a bogus tv_sec/tv_nsec.
Using struct __kernel_timespec (or 64-bit fields under __x86_64__) would
match the kernel ABI.

[ ... ]

> +#elif defined(__i386__)
> +asm(
> +	".pushsection .text\n"
> +	".p2align 4\n"
> +	ASM_TEST_FUNC(cfi_perlasm_indirect_leaf)

[ ... ]

> +	"movl $" CFI_STR(__NR_nanosleep) ", %eax\n"
> +	"xorl %ecx, %ecx\n"
> +	"int $0x80\n"

[Severity: Low]
Will the i386 perlasm stubs fail when CONFIG_COMPAT_32BIT_TIME is disabled?

On i386, __NR_nanosleep dispatches to sys_nanosleep_time32(), which is
compiled out when CONFIG_COMPAT_32BIT_TIME=3Dn.

Both cfi_perlasm_indirect_leaf() and cfi_perlasm_reg_cfa_leaf() hardcode
__NR_nanosleep and ignore the return value, so they get -ENOSYS without
sleeping or triggering a context switch, causing the perlasm subtest to
fail spuriously.  Using __NR_clock_nanosleep_time64 would avoid this
dependency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217054630.1711=
222-1-irogers@google.com?part=3D13
