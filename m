Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159704;
	b=BlI2bgMtaPoRsHw/fA8R+LWlLTfn+dR2HV99yaJr61emKYSeTVYTq3OjzaKN6983rkgB
	 Y8OAt7GL+F514nPj/mmY52or0Yih2mHCmwPuGeuKuAe7FgNfcQYVHrE7osxkT+OegxR3l
	 hFpwbrvON2yPs2TZpc96FFBlAjICdjZO4KFnr/DnN2G3d04l+E+zH4yYGPtTMLz6f9i4k
	 CHdBRiZU0iVzk7zCns7E16ZfWXSbSarSeEwJzqGccgFjdVlLHVH1g26UPwfmcBWwVI7FT
	 TmSpAdNgitkZ0nbSWTr6rmrsUmtmCpz2cvFoX361mFx2O2hxn4Un0oHbMOjo5eEK3+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159704;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jI1YE7mZ+S5a+i30frh3aBYLP4gmODccPkw6IFH+g9o=;
	b=dE93XEAAfwk2Bdwp6DmNpe8atcL2Y8y8gzuEpvKYsM2+VelZCofM9GfstNhzGQmd0pVg
	 jH9cCJBJ71P9PcCsujW7g0a5edAykdfD4b8ei6tTBufYX8155zxfQd3kaY7NpV/ox6wPW
	 usa4PbzSJM70nLQ8NIL5RlxfA3YgwzYapHQWIic9AnMmsz0ElpbgcpSDeMLv9SPUfa52l
	 Z0BK9uxg1oB+mxQPiJ+XrLZ89ErD7MtSaQ0nzqmcDj3bI4Xpf6PUJ3qeGN0cj87qg9wDn
	 HAtbXaA9nfyYpa/Yj//vAJTQ8Zagnq/l+i3cjGQszESwRumsztcrJb/eeRE3Wud8FAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDbN0saY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737EB606A31D;
	Sun, 13 Dec 2026 11:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDbN0saY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF6A1F01562;
	Sun, 13 Dec 2026 11:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797159704;
	bh=jI1YE7mZ+S5a+i30frh3aBYLP4gmODccPkw6IFH+g9o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gDbN0saYggObrVpklR9maRnSwNNCZdOMaYexp/JYuL99WYFrH6ns7p+5miuAHgdVp
	 VtI3meEn3a46h6PRSIrDJ9ZDaRAK7sEEZc/H+fvZV3603lQBwmFrSkIglmCLDcggAP
	 CJdA6hQveAMa4Pt8lcrlUFToEDsxbsAg/OsBuq6hhqplVgbfu1W/m9MZ0P4jFyaLaM
	 FxU2+V41K/Oo9Y1MPs+6+bi868E0smPcTNRhsWHp/q8ntc7pTacMEEYBCg9SfCKtJj
	 CTiAsIIDFIVhbMTDxT33yNl2zoXthhxJUkvMh9NussBUw2d7rR2jrFx2o6I0Ua+XCP
	 GlNvDrZD8FDWA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, x86@kernel.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Huacai Chen <chenhuacai@kernel.org>, linux-trace-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] rethook: link the node before replacing the return address
Date: Sun, 13 Dec 2026 20:01:38 +0900
Message-ID: <undine-1797159698278533907-42e146e25637b123@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261211015502.55084-1-evanfengff@gmail.com>
References: <20261211015502.55084-1-evanfengff@gmail.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 17:55:00 -0800, Yifan Feng <evanfengff@gmail.com> wrote:
> rethook_hook() replaces the return address of the probed function with
> arch_rethook_trampoline before the node that holds the real address is
> on current->rethooks.  A stack unwinder that runs in between, from an
> interrupt or an NMI, finds the trampoline address but no node for it,
> and the stack trace ends at the probed function.
> 
> The fix follows the order that Masami Hiramatsu asked for [1]: save the
> real return address in the node, link the node with ordered stores, and
> only then replace the return address.
> 
>   Patch 1 adds __llist_add_local() to llist.h.
>   Patch 2 is the fix.  It moves the store of the trampoline address out
>           of arch_rethook_prepare() into a new arch_rethook_set_return(),
>           on the five architectures that have rethook, and links the
>           node between the two calls.
> 
> Testing, on v7.4-rc5 without and with the series:
> 
> x86-64 (KVM guest): return probes on 44 functions, call chains sampled
> by a cycles perf event for 60 seconds.  Chains cut short in
> rethook_hook(): 415 of 120527 without the series, 0 of 121677 with it.
> The kprobes KUnit test and the kprobe, dynevent and ftrace selftests
> give the same results without and with the series.  A KASAN and lockdep
> kernel with the series reports nothing under the same load.
> 
> riscv64, s390x, ppc64le: cross-built with gcc 12 and booted in QEMU
> (TCG).  The kprobes KUnit test passes without and with the series.
> riscv64 and ppc64le were booted with v2; kernel/trace/rethook.o,
> kprobes.o and the arch rethook.o compile to the same code with v3
> there.
> 
> loongarch64: build-tested only (gcc 14.2).  I could not boot it in the
> QEMU that I have.
> 
> Changes in v3:
> - Patch 1: the helper is renamed to __llist_add_local(), has a
>   kernel-doc comment that states its rules, and returns bool like
>   __llist_add() (Steven Rostedt, Masami Hiramatsu, Sashiko).
> - Patches 2 and 3 of v2 are one patch (Masami Hiramatsu).
> - __rethook_find_ret_addr() reads the list pointers with READ_ONCE(),
>   which the comment of the helper asks of a reader.

Looks good to me. Let me pick those to fixes branch.

Thank you!

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
