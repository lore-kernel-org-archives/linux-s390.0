Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292635;
	b=BEFIil6xWqyn4VRmLLjAoD7JrXH6RRpCgkJ6tkEw5S3Tlnq74/JhgvfTfZcN+aJMuDW6
	 b+LZ5EfIAFaISmOdGJWHebR28B3e3b0xMnHtAMFyHzMTCkOsnywgmAYqS71fDZkMqjis4
	 vQhmNZroHp7pSTYX6F2WB115P37Z7r0X9M1XwfOCEfz7jyMRDU4OCI7FZha6u/9q3N6sp
	 vDLdTC8JpTT4B9QaQt1puMPe9/ki4wS/wM4389eRpG8SyGBo5QK06Vk03W+qubC4UBAU+
	 RxjxsXVsYCATlZoZDvXdCSyv99PpfluG/78Y6Isk5oNNIlFKUFDyHwkDmlXgkbAbbIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8umeaiy1WksSNAySk2oSnNEzTmcehhWzh5FcGPlV7HU=;
	b=46NKkbiaxkkfLjJ0RW2nu94xO7J5kUBeLgSL/V9Vw+fhTVfAHh7Hkd6C7IIsauoRvCLt
	 u7NA1pInXjyryI38aDfsucE993dq3YTHmcIYmJIdp5uvmWLstEkcFwGgQY+Rkb/Tm2tI7
	 373JjY3+zRRlGbbWkV7xzbWG3IztDYCJjYeBAevurBrf/qxVL876xF6qpKAcTm7CS/QqT
	 JhjC65B3ZMDvOYSMQqG4aQTocVk3+ls/qTGb8G8hUQdnsJDNB4mWSJCx0BGmh8S+WPfNT
	 TiieKlEVi2knhtTRkoUjrvhlu8Yr1YIGbUfqoijijOda+mvOxBO3LmUzIsIU/DmTV6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4hlsW40;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532E4606A31F;
	Mon, 14 Dec 2026 23:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4hlsW40
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9633C1F00936;
	Mon, 14 Dec 2026 23:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292634;
	bh=8umeaiy1WksSNAySk2oSnNEzTmcehhWzh5FcGPlV7HU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P4hlsW404GnYLspocFRqy5MrKdKNtfGie0NPP7cx+8YQ3izzztWtaIzMpJ9qHU9si
	 9TZCz4HAe0bS3eV6Fh6SGbY3MvRDZLUmAg6pUIJ7BKpgB9NfuR4I/foPUi1SYjIzIr
	 zE0vToIuio1GJr+Iiy6aAMqTDBzvx6ZeopXGlhkV5JQRik0/WBEd8JWH+OO4dPEu+c
	 f587wbmAMJS6gFf5/1odCYcDpy0CgE1xN47JiOqUC+2YfxfepuVpW48v8/+cdoIAIT
	 Z4DUykza/53F1WlfSPKYB+xN9uKcxvnfjoyyRZmmmBWiaHj/YrDDYvdoB6OefszEPV
	 UBTcTT/dM0wkw==
Message-ID: <sashiko-outbox-269654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 12/15] selftests/perf_events: Add Minimal DWARF
 CFI deferred user unwind test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214233628.2800829-13-irogers@google.com>
References: <20261214233628.2800829-1-irogers@google.com>
 <20261214233628.2800829-13-irogers@google.com>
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
Date: Mon, 14 Dec 2026 23:57:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/perf_events: missing .globl/.type and used attrs on
  PLT test symbols
- [Low] selftests/perf_events: missing .option norelax in RISC-V
  plt_test_stub()
--

commit 6172d0b9887640d2eed4b036a7156c3e9eab7177
Author: Ian Rogers <irogers@google.com>

selftests/perf_events: Add Minimal DWARF CFI deferred user unwind test

This commit adds the unwind_user_cfi kselftest under
tools/testing/selftests/perf_events/ to exercise deferred user-space
DWARF CFI callchain unwinding across SP-based, VLA, stack-realigned,
shrink-wrapped, JIT frame-pointer, and FDE-less PLT stub frames.

> diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tool=
s/testing/selftests/perf_events/unwind_user_cfi.c
> new file mode 100644
> index 0000000000000..0a6ccdf296830
> --- /dev/null
> +++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c

[ ... ]

> +extern union plt_got_page plt_test_got;
> +union plt_got_page __aligned(65536) plt_test_got;
> +
> +extern void plt_test_stub(void);
> +extern void plt_test_ret(void);
> +
> +#if defined(__x86_64__)
> +asm(
> +	".pushsection .text\n"
> +	".p2align 4\n"
> +	"plt_test_ret:\n"
> +	".byte 0xf3, 0x0f, 0x1e, 0xfa\n" /* endbr64 */
> +	"ret\n"
> +	".p2align 4\n"
> +	"plt_test_plt0:\n"
> +	".byte 0xff, 0x35, 0, 0, 0, 0\n"
> +	".byte 0xff, 0x25, 2, 0, 0, 0\n"
> +	".p2align 4\n"
> +	"plt_test_stub:\n"
> +	"jmp *plt_test_got(%rip)\n"

[Severity: Low]
Can building with -flto fail to link because plt_test_ret and
plt_test_stub lack .globl/.type directives and plt_test_got lacks
__attribute__((used))?

All four top-level asm() blocks (x86_64, i386, aarch64, and riscv) define
plt_test_ret and plt_test_stub as local labels despite their extern
declarations, breaking Clang -flto symbol resolution.  GCC -flto can also
localize plt_test_got away from the asm blocks that reference it by name.

[ ... ]

> +#elif defined(__riscv)
> +#if __riscv_xlen =3D=3D 64
> +#define RV_PLT_LD "ld"
> +#else
> +#define RV_PLT_LD "lw"
> +#endif
> +asm(
> +	".pushsection .text\n"
> +	".option push\n"
> +	".option norvc\n"
> +	".p2align 4\n"
> +	"plt_test_ret:\n"
> +	"ret\n"
> +	".p2align 4\n"
> +	"plt_test_stub:\n"
> +	"1:\n"
> +	"auipc t3, %pcrel_hi(plt_test_got)\n"
> +	RV_PLT_LD " t3, %pcrel_lo(1b)(t3)\n"
> +	"jalr t1, t3\n"
> +	"nop\n"
> +	".option pop\n"
> +	".popsection\n"
> +);

[Severity: Low]
Should this block also specify .option norelax alongside .option norvc?

In non-PIE or static RISC-V builds where plt_test_got is within +/- 2 KiB
of __global_pointer$, linker relaxation can drop auipc and rewrite the
load to use gp.  unwind_user_cfi_plt_frame() requires the unrelaxed
auipc + ld/lw + jalr sequence and returns -ENOENT, failing the PLT test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214233628.2800=
829-1-irogers@google.com?part=3D12
