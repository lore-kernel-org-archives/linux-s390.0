Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.136.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712883;
	b=VZKHTJFEHRyH1V12D8ZGH3niW+hJnvq4wOPWqHswYHTy3vhwQr5CYd9pTnORIAdpuMzH
	 Ic4Rwn200iaatFGDgg8rGhfnw3+DF3RqQeXQmY7wxCu8BT1h5tc3Y3lRHbkOph4RIffB7
	 U0crSm10Wl0GjBC1uFh3Z9Wg5UEHByosIdr7X0bWa655d1MAfh8x7C7bg5Lsa1kfHGNJH
	 0eVjqjbyCWaEUbPTRJcijcjonS4IoQQwxyi05n5L3OGvsTIzMnu7xKCTwPxZkp4x7pMmm
	 5v2ssKRct+5PHXpyUm2lBktKFb6OjPk7FEz5RdJhVYAPJXqQUc/DTkEQnDWrgOo3W8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712883;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=xgJuxlKtUOKr0bOqxgaP6zhd3NuAok6gdcl5hD5LL70=;
	b=U9fUtV67hzj8bxsxTtQEMuc48khIKSlB1K1gJt7rGbWeZbaKn7H34lRLbqbN2EZn9/8A
	 M28oy3me3oIa0zGSv6SqeGbVHwQJ/uLzf1KbDGSnUJQwu+ylfrCLGPEj8XvARw4Vjmpf9
	 AB4CC5m8WCGzyqf7gpsKolqgJSKGHDz7OUleFfRJfjm8FXF+zcp8/AWlW2jszAdejOpZ8
	 zd+y3iBXx/LG1i3AIpzAtZEJLVim74hF9wbMnFhr6B1TR2LbDn3AyZBnPVZGfS4cCE9wC
	 pqsx+GOL7QfbQVTS4OLgwIVI6K+80FQ/IvyiyDJ/DGT/HOBZfUvssQgvYVo5GyYpyPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unibo.it;
	spf=pass smtp.mailfrom=cs.unibo.it;
	dkim=pass header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=hc337+K+;
	arc=none smtp.remote-ip=130.136.161.50
Received: from mail.virtlab.unibo.it (mail.virtlab.unibo.it [130.136.161.50])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0AD1606A31D;
	Tue,  8 Dec 2026 06:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0AD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cs.unibo.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unibo.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=hc337+K+
Received: from cs.unibo.it (unknown [94.32.99.206])
	by mail.virtlab.unibo.it (Postfix) with ESMTPSA id 656941C006E;
	Tue,  8 Dec 2026 07:54:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=cs.unibo.it;
	s=virtlab; t=1796712879;
	bh=pllv84X8H7OH+dL5Co8okVJjWJQUeSYFKue53ces3LQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hc337+K+1onLjsZ1jglzlR2KkDSXVK7EfsLSGFk7/JtQ2RkFdinmeBRYRpZ5z7U+r
	 z++LCzDvRsAmXl7oEC3R6UeEUb56Dgd16KOk6+cY2Unk+8ZU2+hF5fAbsCyxVz11up
	 l7o6Wdaste48eifCF3lfkCFxrFCkt/gb/ypgKAZ8=
Date: Tue, 8 Dec 2026 07:54:37 +0100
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
Message-ID: <axeprbAd7mIzOToG@cs.unibo.it>
References: <20261114181923.370930-1-renzo@cs.unibo.it>
 <20261114181923.370930-2-renzo@cs.unibo.it>
 <avyGylgRmpAHan9r@redhat.com>
 <aw7OeaUqwQr_Mfnu@cs.unibo.it>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aw7OeaUqwQr_Mfnu@cs.unibo.it>

Hi Kees,

resending the ping with you in To:, the previous one only had you in Cc.

Thanks,
  renzo

On Tue, Dec 01, 2026 at 02:41:13PM +0100, Renzo Davoli wrote:
> Hi Kees,
> 
> gentle ping on this one. Oleg has reviewed it, and the only open point is
> the new ptrace_skip member in struct seccomp.
> 
> If you'd prefer it stored elsewhere, I'll rework the patch.
> 
> Thanks,
>   renzo
> 
> On Tue, Nov 17, 2026 at 05:54:34PM +0100, Oleg Nesterov wrote:
> > On 11/14, Renzo Davoli wrote:
> > >
> > > Add a per-task flag which the tracer sets with
> > > seccomp_ptrace_skip_syscall() while the tracee is stopped at the
> > > PTRACE_EVENT_SECCOMP stop, after it has set the return value.  When the
> > > tracee resumes, seccomp skips the system call like for
> > > SECCOMP_RET_ERRNO, which every architecture already handles without
> > > touching the return value.
> > >
> > > The flag is cleared by the tracee before the stop and written by the
> > > tracer only while the tracee is stopped, so it needs no locking: the
> > > wake-up of the tracee orders it like the registers written by the
> > > tracer.
> > >
> > > The next patch uses this in PTRACE_SET_SYSCALL_INFO.
> > >
> > > Suggested-by: Michal Suchánek <msuchanek@suse.de>
> > > Assisted-by: claude-opus-5-5
> > > Signed-off-by: Renzo Davoli <renzo@cs.unibo.it>
> > 
> > I am not comfortable to review this change ;) Kees, can you take a look?
> > 
> > But it LGTM. So FWIW
> > 
> > Reviewed-by: Oleg Nesterov <oleg@redhat.com>
> > 
> > 
> > 
> > (As for the new new member in struct seccomp... we can probably avoid it
> >  if you don't like it, but .ptrace_skip looks like the simplest solution
> >  for the start)
