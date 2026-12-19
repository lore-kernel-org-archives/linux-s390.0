Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.136.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668829;
	b=BCLnA1/BxCR9BtuVE8WY4qHNIEAdZ4QTFsxGjCFdwqpBlrp7LUV4JCmNmJNvGrvy14SX
	 T5DbXdBXsLcjrkWQfT9iKkASlkHezWlMO1yLWGDxZxlBnWD9cd7rw1/JNWpRifWtr8q6a
	 ELQSkuXB1rHa2Oc6Uh8sEiF+mwcqUsGmZY9Nl4PgqWapaTJbqCWqwjLgzxbPIHpH61362
	 DP9Tzw0Qv/R8rKLqBTD4yfQ9i8eNh9zkc5QCbRrsHXu85TVBbjKF9I08k6ddr34LKNSN+
	 dk6d9d3RCuHkKH6dw5xm7tjxiMSMltTWD/1LJqM/vb/06qXmVVkLfdZo731URXdn44Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668829;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=tbd/QjBKSA/miogOgNtFxIKJ4F0uvvpORPXNNJ65ZKI=;
	b=ECF1ZFd4drgVf1XNbvA8LK5nLnKpCMLdCB3rC0rUbwnrukdjGC9V4WZvR0LR4+83xxCm
	 yx80WJivvUjqs9oqRZAKFCxJHoWTphIJplZ6iL3xZrqHxiOCufpbFGnIrsd2FRCqYUoo0
	 XqLZZmGZ6/Vm3HzkJv/fqKc4kVvq5kg3rK5KTXs0PDPO+z2eFFL2zy5BI+pCx9ovypGzU
	 7wkTUQ8xtMG4r/FLkAJWFMYaDQKA6NByeE4yLonk1RBVr+C0AZMsaqqQHADogHV9WmVU7
	 lcBHYocnpvMKgHH6B6IL6ODsB3YlVLFt6PZ7UZF086N8jLAwHjocDsSkbOBJ1If5ZvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unibo.it;
	spf=pass smtp.mailfrom=cs.unibo.it;
	dkim=pass header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=jSDrpuQ8;
	arc=none smtp.remote-ip=130.136.161.50
Received: from mail.virtlab.unibo.it (mail.virtlab.unibo.it [130.136.161.50])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96950606A32F;
	Sat, 19 Dec 2026 08:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96950606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cs.unibo.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unibo.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=jSDrpuQ8
Received: from cs.unibo.it (unknown [94.32.99.206])
	by mail.virtlab.unibo.it (Postfix) with ESMTPSA id A5F6E1C017D;
	Sat, 19 Dec 2026 09:26:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=cs.unibo.it;
	s=virtlab; t=1797668820;
	bh=4YtvWw/gxEHdc1D1cwh38rv2JgjyNmnOC+Q31ZfHTko=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=jSDrpuQ8uaJszle1PtwmOdhSMPcYnUFbDA2Qz02xR1lK0BqgVats9+5+N0pxl5ipP
	 rZXLDhjrqWnVGbvIQEGL1BHstFkgOheISmpF8Owo9WCN0WITw9bDcVCrdKwPHwIuLM
	 CWTDuzOY93ADVQuYGQh1AX6DejugWWNvPdVKgDNI=
Date: Sat, 19 Dec 2026 09:26:52 +0100
From: Renzo Davoli <renzo@cs.unibo.it>
To: Kees Cook <kees@kernel.org>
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
Message-ID: <ayY_ke1mn3BrQAWo@cs.unibo.it>
References: <20261114181923.370930-1-renzo@cs.unibo.it>
 <20261114181923.370930-2-renzo@cs.unibo.it>
 <avyGylgRmpAHan9r@redhat.com>
 <aw7OeaUqwQr_Mfnu@cs.unibo.it>
 <axeprbAd7mIzOToG@cs.unibo.it>
 <1797489672.fe6a4231dfaf66cc@kernel.org>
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
In-Reply-To: <1797489672.fe6a4231dfaf66cc@kernel.org>

Hi Kees,
	 thanks for the review.

On Fri, Dec 18, 2026 at 10:21:35AM -0800, Kees Cook wrote:
> My one request is about its size. As a new last member, it makes struct
> seccomp 8 bytes bigger on 64-bit, in every task_struct. "mode" only holds
> 0 to 3, and only C code looks at it, so could it become a u8, with
> ptrace_skip right behind it? Then the struct keeps its size.

Sure, I'll do that in v12.

> Also, while you do have a ptrace selftest (thank you!) can you add a
> small check to the seccomp_bpf.c selftest too?

Yes: a tracer that skips a system call at the PTRACE_EVENT_SECCOMP stop
via PTRACE_SET_SYSCALL_INFO, with both a success and an error value.

I'll send v12 after the merge window.

	renzo
