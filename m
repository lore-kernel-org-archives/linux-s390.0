Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440069;
	b=ZSx1bog9r9y1DUY08fDAqgNDgLMNWULimNHJ6piYDrJeearJ/Gt26MlAFTjpKqlGgUJ1
	 iTUp+/p3WoJlYAcxFk6iv1JRBrTcGGU0/ugMDkLWlPCC0KfbEahip5+KsjvMOB2GatK6W
	 3tN1eoLnu4IaIpDKrrE66Z2Z34x9LbLdh6VvR0+0nA/SeNfbtm49TRQcXCp88TF+EYSWR
	 8qKfAzjV9Y9CdVtokVeiA36FL+6hVqQRHi40AoVOX0UKkaxi9PC/glMnx502OprE7XW07
	 Vke56iRUShCv+tM5PRDoevg1B9E+iTsFnQz1C2wIUQroBp+8CTRrfPCkIqeth28gi7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440069;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JKAVwj/MXIww/ogOfFqZETeEZk0fPLsVA4aopw8fwhw=;
	b=mz3bBxQI9esDlNSxKF31PBHkSYe8grJUMZUVsAkBxA3yqR+jd1piSRg55XzUXO21hQNG
	 UJQAYchQRQw6uADmgZngMLv+qg+egE7S0lEzx9Nliuww8N472yqVA23DH8T85CK6zfNWF
	 QkvjAcTW9Gfzc7G8V0+pBTDV8Zkwl03f2O7cGcOsLD+0XTORkn2W8mLZVgr/prEUDwRCF
	 tO+WlpAZFMJdcGcL/IN4a0u0LncNMgmavHNSoGuyVSaCYrS0xoCLwhMtyrpe9YAJDB6Cl
	 ZudfhY91B3YukufvGurl2fyL6FXRfawzmAUoNyIdm3Hs/rJEJ9pIrTYQAipZK6aaWLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fo8/MLx7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4837B606A31D;
	Wed, 16 Dec 2026 16:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo8/MLx7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EBBD1F01562;
	Wed, 16 Dec 2026 16:54:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440069;
	bh=JKAVwj/MXIww/ogOfFqZETeEZk0fPLsVA4aopw8fwhw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fo8/MLx7cn+6mBy55hwWjc+m4se80hAp0Qcv4fnhmiMZNJnCOHYjkTjdCUBZFNLSp
	 WzwbUCzBwpBAwcBZpmcygTSQEd2WtZ7ASAkmF+iUxgAO1rpG3RWbwGC5hSp9APAmqE
	 G13jVZneRhqLLEAgUfjEh9lGirTql2HHkBcOU2Ucq3/e17ekUBHnJisGUlQvCX1s40
	 KK/5xwnXR8l0oK8ZKsj+BJYuwcjUUTqeqi/ZOiHAJwRibuQhqZ1ZuPZxhyCrEdcGSC
	 JbAWaxhVNPiCJpM39kFT1B3w+yYBHSgQsBAyByLw/Qy6cmcywM5cbw/zcXaGZEaLDg
	 VYGPWvGV9IB4w==
Date: Wed, 16 Dec 2026 18:54:17 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, Yao Zi <me@ziyao.cc>,
	Han Gao <gaohan@iscas.ac.cn>, Han Gao <rabenda.cn@gmail.com>,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev, kexec@lists.infradead.org,
	linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Mikhail Zaslonko <zaslonko@linux.ibm.com>
Subject: Re: (subset) [PATCH 0/5] riscv: kexec: fix kexec_file with
 CMA-backed segments
Message-ID: <ayLCObs5hRfsqUXV@kernel.org>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
 <179630992111.2072530.6357324258898333104.b4-ty@b4>
 <20261216163621.768103A4e-agordeev@linux.ibm.com>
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
In-Reply-To: <20261216163621.768103A4e-agordeev@linux.ibm.com>

Hi Alexander,

On Wed, Dec 16, 2026 at 05:36:21PM +0100, Alexander Gordeev wrote:
> On Thu, Dec 03, 2026 at 04:59:53PM +0200, Mike Rapoport wrote:
> > From: Mike Rapoport (Microsoft) <rppt@kernel.org>
> > 
> > On Fri, 23 Oct 2026 15:33:13 +0800, Han Gao wrote:
> > > I ran into these while doing kexec_file reboots in a loop on a Zhihe
> > > A210 board. Things mostly worked, but every few rounds the next kernel
> > > would hang or purgatory would spin, depending on where the segments and
> > > the DTB happened to land. Most of it goes back to segments now being
> > > allocated from CMA, which exposed a few assumptions that no longer hold.
> > > They are separate bugs, so each one gets its own patch.
> > > 
> > > [...]
> > 
> > I'm taking kexec fixes via the kexec tree, they are relevant for !riscv too.
> > 
> > Applied to kexec-7.5 branch of liveupdate/linux.git tree, thanks!
> 
> Hi Mike,
> 
> kexec-7.5 branch is the base for s390 crashkernel CMA support series in
> linux-next: 7f25ee99d571 ("Documentation: kdump: Add s390 to crashkernel CMA")
> 
> So far it looks like the branch is going to make it to 7.4, but in

You mean 7.5? ;)

> case you want to rebase or drop it, could you please let us know?

I don't plan to rebase or drop anything from there.

> Thanks!

-- 
Sincerely yours,
Mike.
