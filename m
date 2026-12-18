Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618096;
	b=VfjeCSxpOAunRL6qImyHv4LLz+P1py0C+G8uMn4M21GrX3frXQtdm8sZf3cEQxVkOalF
	 Qngj3Uo++C8+NdPkLmkO+mu8pJZvT0Ecr6G//TkYD/pwthyA2cG17YZjEi6em1XMJ2IK+
	 02qvbx0oynS3upDNFKEP7isw7D6oLbS6Spu7MxGN31o9ynjnNSZizm9h3pcjCmbT70MOE
	 rENl2/l/06vNKpdh8+8ObPjK90TUIHX2M0ERyIhh+6AzVqhwj72XncfNW7BTGCs4YOxi4
	 HxN+cKS6xHjHy60E0sq4wPggEMYRF2ZCVWGHaYVEbLhmhqWZEI3bW057xbhKCGeenRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618096;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TokZF+MLpoYE1KGqptIQjXbJcFoChb3wQkniSn+3S2E=;
	b=tgzZFFpSNMj7ZVbsAxcwX3sbE4wOMkhS7AfhjHwCad3biW78zqYZvSNOaaPTX2UrveMq
	 JGcy8f1JeCfU+ExigweJ5Z8q297Rm5+/ry4X8OMCv5QsL8krR1NTk9GZhkL+fXuqzpkQp
	 5vY9n+yD8OCTjUtqyHmhNtQDsHOvUfC1EFO8W9bAzHghF7DP8Lo+dOeFY3IvE2NdLmOEy
	 EXZ96TBE8+dOI92AoKoIzyKmseo1Gf4NFiYqh96Uu+o4povjpBD81uOLWXxIeap2W+HEd
	 /ZCTzH5erN8sJ9mhoLFAFaYW2UuXDO+xHYONndLSDJUyXoPmY81A5awUT/EDU2Nq9rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuRJ83ZU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DEDA606A32D;
	Fri, 18 Dec 2026 18:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuRJ83ZU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 988431F000D9;
	Fri, 18 Dec 2026 18:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618095;
	bh=TokZF+MLpoYE1KGqptIQjXbJcFoChb3wQkniSn+3S2E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GuRJ83ZUZ7Pkj6x360e3UL7ti1jz+qoAbgb+71tRNIIewpC4SIt3xjFS5KF2+M4Wt
	 XrueNMn+0qwDMRIFrlL1FLSz7fgDa5ZRzefvoTY++XXKVqYJh3J9te3Z2VthodYrDN
	 MnA0p8MflRhsDVpC5WCqjdRr0xoTxf76IQxcRrwMBCommpRS09zUjiim6tCwCMeg7B
	 1ednZG/9cNkLEUUhLY/ZalbqipkmClLGdvdLj0wskpPnQB6s14jeUVWHvarHChhnGH
	 upNOfMAJ1EXODkMpLTavYgW3t0d25bbJKJaSbA/797ST1Pdjhyj5wKwt3M6Cau0Nqh
	 lq6OJt7QzpoCA==
Date: Fri, 18 Dec 2026 10:21:35 -0800
From: Kees Cook <kees@kernel.org>
To: Renzo Davoli <renzo@cs.unibo.it>
Cc: Oleg Nesterov <oleg@redhat.com>, linux-kernel@vger.kernel.org,
	Davide Berardi <berardi.dav@gmail.com>,
	Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>,
	Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>, Thomas Gleixner <tglx@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, "Dmitry V . Levin" <ldv@strace.io>,
	Alexey Gladkov <legion@kernel.org>,
	Eugene Syromyatnikov <evgsyr@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, linux-s390@vger.kernel.org,
	linux-kselftest@vger.kernel.org, strace-devel@lists.strace.io
Subject: Re: [PATCH v11 1/3] seccomp: let the tracer skip a syscall
 independently of its number
Message-ID: <1797489672.fe6a4231dfaf66cc@kernel.org>
References: <20261114181923.370930-1-renzo@cs.unibo.it>
 <20261114181923.370930-2-renzo@cs.unibo.it>
 <avyGylgRmpAHan9r@redhat.com>
 <aw7OeaUqwQr_Mfnu@cs.unibo.it>
 <axeprbAd7mIzOToG@cs.unibo.it>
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
In-Reply-To: <axeprbAd7mIzOToG@cs.unibo.it>

On Tue, Dec 08, 2026 at 07:54:37AM +0100, Renzo Davoli wrote:
> resending the ping with you in To:, the previous one only had you in Cc.
> [...]
> > gentle ping on this one. Oleg has reviewed it, and the only open point is
> > the new ptrace_skip member in struct seccomp.

Sorry for the slow reply, and thanks for the ping!

The flag looks right to me. The tracee clears it right before the stop
and reads it right after, so a stale value can't leak into the next stop.
And since all it can do is skip the syscall, there's nothing that the
filters would have to see again.

My one request is about its size. As a new last member, it makes struct
seccomp 8 bytes bigger on 64-bit, in every task_struct. "mode" only holds
0 to 3, and only C code looks at it, so could it become a u8, with
ptrace_skip right behind it? Then the struct keeps its size.

Also, while you do have a ptrace selftest (thank you!) can you add a
small check to the seccomp_bpf.c selftest too? I like to have everything
in the seccomp logic get represented in there too. :)

-Kees

-- 
Kees Cook
