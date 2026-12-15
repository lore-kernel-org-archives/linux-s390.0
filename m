Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331743;
	b=UzgWEDlczUfoYJvVRIbuj04YixijqC50l2DstUZbUChaRkiRYt9QGq1TSVj0CtCCO/FZ
	 YQK1ilJIv+MrMPDiTOuvh1tmM1p43VG2dLbQAn1OgMhf+3IwgmWrBzdGa1ZXkh5fRZCWx
	 lzizSUM25AfdmykLCAshrS+2WCg5HGwAUvVN41EpamOhB2EJzv8ucCK2aq11oiHiJyUeb
	 qnztbl80GekFbGjzEvxNcndBMQOIhD6lTwlYZ1bGW1iESTsZm3TIZI1ySZUF46TBcaraA
	 Xzaqr//xJvyLHXwNuWxs9kpd9Iwd74jw7SlPUy44N4wlP4PAikOZeSKEJW+jquH/Zdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331743;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=t1Xg28/sbDTUAafg//zXcxhZnec6GfIr9eqIe3ggr24=;
	b=oaYyy2VVtHGWAcZMIKWOfkj9rMlzVzIrfMZRkFeaLmgWWneSW9coljdxv5taXphGMsa0
	 SgqTNTSZkDpq/aoaMgZz4npxQ5oAC5rvCXF+26WuMKTQ8ADcikXa018xaZL5Ij5TNz0VW
	 RQ0upUNJP0Vfd1RKwzUAcHcqtLK66nb2IXoIcK4S3mEP61m+cpP1wV9+QFLG3TEihDJBa
	 mXqj9o/3MHfwgDvZWmRrBYGSTRvJjrQQGF6DqGZlswvCKOxU+HFsKPjfU4GJ+PqtEXL/Y
	 dGL8cwYsIXfq7iLCxroZ6I3rvqNKHvn3ztHk9nQvvJ9MWVrI8dTX1F6lCvYucKmzTWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b="bexwW/oi";
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8A8606A681;
	Tue, 15 Dec 2026 10:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F8A8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=bexwW/oi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=t1Xg28/sbDTUAafg//zXcxhZnec6GfIr9eqIe3ggr24=; t=1797331743; x=1798195743; 
	b=bexwW/oiJ2U5vzExdz8pt1r18NkPWr1KFgSy2NPeScGaiHf4HADiObpKJ8BS99MVo/rySbZTkG8
	hRIiaRB9ZLdsWDBiuHX0riWOqKOIdR7nIdZ+Rce7Tjz2jS8oeEi8xz8X8XMXo/DX6Mb6ytdtPR3FO
	g7UPxze+1fSoM94vXhUb8Qf2lQ3Xf/NLqmD3nI5JeN3Vm06PsNLAiU1zWifwU05U9BhGO36F46Eae
	y04QbUvoZGdX9bZN1pTjUi+8j3TASEJF2uxtOnlzfNhgSRc/AjbeDR53VT6dbecSJbHzhz25BbgyU
	pUerLZapP6rSPCCvsJJ+0x8fq28wYibpEd+Q==;
Received: from [167.220.238.95] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xdQ5c-009CBF-NK;
	Tue, 15 Dec 2026 05:49:01 -0500
Date: Tue, 15 Dec 2026 16:18:52 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, linux-perf-users@vger.kernel.org,
	linux-s390@vger.kernel.org, lee@kernel.org,
	wsa+renesas@sang-engineering.com,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	anup@brainfault.org, tglx@kernel.org, ptsm@linux.microsoft.com,
	ssengar@linux.microsoft.com, tgopinath@linux.microsoft.com
Subject: Re: [PATCH v2 03/15] riscv, cpu/hotplug: Update name & callbacks to
 match their hotplug states
Message-ID: <ayEbFIgTHfxD_H0A@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
 <sashiko-outbox-255990@kernel.org>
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
In-Reply-To: <sashiko-outbox-255990@kernel.org>

On Tue, Dec 08, 2026 at 08:39:47AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] riscv: commit message falsely claims teardown callback rename
> --
> 
> commit ccef3973b878f1e200f1b27cc068bfc53d5ce6ee
> Author: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> 
> riscv, cpu/hotplug: Update name & callbacks to match their hotplug states
> 
> This commit renames the RISC-V cpuinfo hotplug state name from
> "riscv/cpuinfo:starting" to "riscv/cpuinfo:online" and renames its
> startup callback from riscv_cpuinfo_starting() to
> riscv_cpuinfo_cpu_online().
> 
> > riscv, cpu/hotplug: Update name & callbacks to match their hotplug states
> 
> [ ... ]
> 
> > Also, rename the registered CPU hotplug startup and teardown callbacks
> > to match the states that they are associated with.
> 
> [Severity: Low]
> Is this description accurate?  riscv_cpuinfo_init() registers a single
> hotplug state and passes NULL for the teardown callback, so this patch
> only renames the single startup callback riscv_cpuinfo_starting() to
> riscv_cpuinfo_cpu_online().
> 

Agreed. I'll drop the mention about teardown callbacks in this patch in the next
version.

Regards,
Srivatsa
