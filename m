Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980571;
	b=VdOjZyzmhMflgNy+g4M8hBL3oFxEb4jrxcK9QfvQXXhjQPTEPei5vgxkHwUjy0i0PyKe
	 j6sVfd8e9APgDy8UWY9ggU+HsnwGYyJYVpMKEYHRAROJ4uZy3PVbnE6DhKxGYuVeSggxs
	 CPRZLWdWCNliM69jGgJgMDCpUiSUEukvdPP6qOJRiiliPa+gcodfWLzZGY5A3zQJUSE2L
	 lp90ng5pvBn+AKdNn+NebB3Tewa3k2SWeYGoXBwH5eeXAQ/Gor63PS2XXNZySkml1U7gF
	 BKZzOs0IqS56OH95DLpaY35r28c2Zd+YguIzghyKw1cuzaujKUisVrxU1VvbgMyVicA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980571;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=WHVRWMXFCPGRG1B4D1yAV61WUY1pEMQ84kNKC1FoDjs=;
	b=5CZIdHFv+YJ0ug2rMgDvzkPGP8w1nX9Wn7rf2jws3gfDWMryK1WCeVtLY4RRF05s+Wnr
	 iL/h/ZWz4WOiDz4kEZy/EJMrwG0PmOICTovS4bVylxOuHsko10d1cNsJXdmSv2ZNe0YD5
	 PFd+g1cE1/DOQaRqcsf+0lii6bRZzD3uY6ERTCqbDWyetFZirIPqYKJ42cmpu+f93PWuk
	 DkFd46eXBMpKr0ilMgBICasGX9TjSj43GgV9mW/r+fxBexyLiv0u8/lXA0jD5gjuorxvT
	 XJHu2lzbQVJj6nt7h6HZpszyVaxeG7XFUNpc9/mhiXhlm48xMzyCFW/ynIaOxIjA0bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b="R0jzBy/7";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JXSX7iHR;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B23E606A325
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 09:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B23E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=R0jzBy/7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JXSX7iHR
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 758CB1400234
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 04:16:10 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 04:16:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796980562;
	 x=1797066962; bh=WHVRWMXFCPGRG1B4D1yAV61WUY1pEMQ84kNKC1FoDjs=; b=
	R0jzBy/7Dvn2wMjgyFQiCksfynp/ZRV1a3uofctCjOmRMbr0kQAey4Pp0LUbwAIO
	7aspY8ZseSkJ2XdoXI9UwbogNNpc6bj+v1SlJJK5t1s1DjOuQAMOw3IwTGkLons0
	JkzRgV1ouqWPF3VE20HjNWdyLcHTea9gGIzaB8FXtV7nr1OX9sC4ytFysOrnuGca
	4rr5qc3QmgScrv9mtvhSejeBQIk+WNPWtRxFkU6gBsgW09BE9sDHi+RMxXwu5DMh
	FWuMNUkXI4718Yg2OQmW6q/MbSnIaGKjckmVvqgtecC7E1GlP/LqGYgu63Ui0I9n
	OLv3XydazhGosCXYm4dtPg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796980562; x=
	1797066962; bh=WHVRWMXFCPGRG1B4D1yAV61WUY1pEMQ84kNKC1FoDjs=; b=J
	XSX7iHRcO7/g6pDAEAqyGNK8/3Dr7ryKkjhE1+gqD/lM7w6QszUhQ174FLCgo4Yj
	jaBRG+9vBRzoUNdzFpn9RgkMH5d13mQsIurOUFwfwn7WI/YaBCyzA60S1OB5d3yg
	I4/lS13hDlkaq5fWBqiKvs9lqlo9Uu/5GN4JJ3e23Qwza+xvJdqYIY2nN5aZkYzO
	Qek08PAFhYZKGsSVud5xPhGs5oYXiJiVhXt0sV7vt1XYvdWgohTTZN31vR5IOxfn
	RrqEawoz+6VUrmn8FGZyCvDb4j8FlKqaPKmB127vGH9maewT1Y4wmH1/cxiXEjyM
	SI7ELUJ3/BknB0erzH2Qg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796980562; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LXMzOTBAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:ODEW1NCgmWYws03H4RHn3Q3ZNFeG0TyVm39bDvLPVsAZf1/
	aOyZ7qq9q8rDOuTLDWibNhfzQbHQuKtuRocOQEFxq9qGTWageunqP+csYrgNJVSX
	V9+RFMTBJDZZZgcR4/QbTzKtPu24TMUGbtSZsgvWf8i5YNkHPr0WsxSKscl4jcGA
	K0vmKfjinjZ8lLyMMdk3/bSgqGLepJTZyyVH9Y4aLRGS/SeOJxBgR9O0tnjQG2CC
	F7CX4bChiMoolD6UjwTOIKuXceSX3hiUvT2M9JFLE/0Foex8iZZTSf3NHXz87oxQ
	fTMixZxYlgWBMacM3aKT200BuDHakTD5Ldp8X4w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:iRUFIFWxk1j1lVr7QwY473Yq/2enXVUlNbN144w/MlQ=:O5t6BSb7FU3/M5921/CXEXNp+nGj77NKCeugrrIXfyo=;
X-ME-Sender: <xms:Tb8ba7eBOLPjr0LEbPLsmqQchJj2yqAe7cmJL5w6tZ8S7gpNL19qqQ>
    <xme:Tb8ba8B43DVnjbv7Y9KQG7zmAkdAP8ruaiWDwAmqdho07KI8pjKgI0rAArygF50Ve
    PLgjJ9C880dfLorzQ8yq7vWo1KohfGs90BN7XhpNHwVKfLGbgP2LpXW>
X-ME-Proxy-Cause: dmFkZTEZMYCr9LdAe5mmvVqPcbxmo2ZfziC8Ad37TpnhYvFFGskf+OC0MHtSemQYQNFEIE
    lwM9wMtMzwAHs+rZqzNZBvNuP4O/jHg1ngfNkabUmmn4JkdDTJ1IUvAgOJffXBLC1NyqV0
    DPgYrBfeN/WgY80W82noXMHhnwk5u/fwIZlYAhLrqwHqfo9Ur/vDdezFR2LRU1FK5sC8Fg
    UyrqYetiAP+KAe23yGeEK1n+au+KnP8rkRT4/DXQLEtgmLA7mW2BGRhjWgl45VAKSMtvfL
    VeXnSmCf+nQlZ5ALFXIrOebcT1X6GChU+i3z/TfU0P8a2zN6yyLiwSrr7kCuULZ+ulg7tG
    aCXQCs6YbEp3qngJ5YlZE6wXqnnPYWtkN3r5kYmx931t1cngHf19B9mbIfleMUlpCgeZo0
    zESq7nLd/by51Jem6PMIs3Bbi+JQEfD9/Y/45RT1cqFI6TNaaJUWetunRLpP6PK2Z8M87n
    WXyBCbzVjnV6zgIpTG1Rv2zt9ZfEJ4qGJpW04ZvSQO+jhkg1shBpMW2LLfvgnrXxWQOSx1
    9qQlZf2sQT0InZFX3IbdlWloT6HOXUM2qLrV5tw/Iv2n93JKLURt/222YSfd0ot/aA4C2J
    CB+28TE/rMs7EDv94P+IqSwFmYG1WrZ+54LR/Dg4i3kgvTVQ5YFSZQkyZu1g
X-ME-Proxy: <xmx:T78ba2WDlQJfKAPPZAIIRWZO3csq3odlwI-8aZxRqqT9tY28JSGhsw>
    <xmx:T78ba9SId0fkvc9I_9iWrhjtkYWzB-law4_yyc_ZGjRd-zl94ehvMA>
    <xmx:T78baxBtA9s4FUTVvkFLNI2_1R6gJjEkvNyRmeATzjZc4S_g3zuDEA>
    <xmx:T78ba4RrWlwa6U3qSCTVfwIFoiuMp0r3MsSMx_tFsWPPWuuYBewRsw>
    <xmx:Ur8ba8J6z74A9qGQ_Xu0QG3zrsxTdURSP1DXHDCEXsafv_tKpd-03hGB>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E57D832A009C; Fri, 11 Dec 2026 04:15:56 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AxCIM4loqCzg
Date: Fri, 11 Dec 2026 10:15:14 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Robin Murphy" <robin.murphy@arm.com>,
 "Sven Schnelle" <svens@linux.ibm.com>, "Marc Zyngier" <maz@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>, "Joerg Roedel" <joro@8bytes.org>,
 "Will Deacon" <will@kernel.org>
Cc: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Sudeep Holla" <sudeep.holla@kernel.org>, "Ard Biesheuvel" <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>,
 "Hendrik Brueckner" <brueckner@linux.ibm.com>,
 "Ulrich Weigand" <Ulrich.Weigand@de.ibm.com>, linux-s390@vger.kernel.org
Message-Id: <ee8f0dc0-08d6-43d4-99a4-6346f4d3f0cf@app.fastmail.com>
In-Reply-To: <160e7ab9-7139-47f0-b9df-fe231e3f93e9@arm.com>
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-4-svens@linux.ibm.com>
 <15fbf9a0-b6ca-46f8-aabb-49bd06494244@arm.com>
 <53949b15-1a97-4612-8d6a-c2084c736733@app.fastmail.com>
 <160e7ab9-7139-47f0-b9df-fe231e3f93e9@arm.com>
Subject: Re: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator driver
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 19:16, Robin Murphy wrote:
> On 2026-12-10 5:40 pm, Arnd Bergmann wrote:
>> On Thu, Dec 10, 2026, at 17:12, Robin Murphy wrote:
>>> On 2026-12-10 2:42 pm, Sven Schnelle wrote:
>>>
>>> As far as the rest of the driver goes, the lack of any kind of
>>> synchronisation is rather disconcerting. What prevents TTBR0_EL1 going
>>> out-of-context while the accelerator is... accelerating? Certainly not
>>> SVA, that's for sure.
>> 
>> The st64bv0 instruction in this case is safe because it is executed
>> synchronously and there are no background memory accesses once the
>> instruction is completed.
>
> OK, then it would be nice if the patch made that clear. For all I know 
> the payload of the ST64 might just be some source and destination buffer 
> addresses and the return value signifies "you are number 37 in the 
> queue, I'll have your result in 5 minutes."

Right, that is how Intel and presumably Microsoft are using the
enqcmd/st64bv0 instruction and how Documentation/arch/x86/sva.rst
describes it. However, the Arm architecture reference manual
definition of st64bv0 leaves out any mention of what the device
does with the PASID or an IOMMU, it only defines a method of
sending 60 bytes of user registers plus 4 bytes of kernel status
to an I/O device and atomically return 8 byte result, which is
very similar to what cpacf and dfltcc do on z/Architecture.

Whether the implementation of the MMIO register space is done in
the CPU, in EL2/EL3 firmware or on a PCIe device should in theory
not matter to the OS or the architecture, but I agree that in
practice there is a significant difference between async operations
that require an SMMU and a valid PASID and synchronous operations
that may or may not be fine without one.

> It would not have been my first guess that you can offload enough useful 
> work behind a single atomic memory operation without blocking 
> asynchronous exceptions for an uncomfortably long time, but oh well, 
> interesting!

If you are interested, you can read about "Specialized-Function-Assist
Instructions" in chapter 26 of the "z/Architecture Principles of
Operation".

>> It is SVA in the sense that there is actual hardware using the
>> process page table to access its memory transparently, but it is
>> different from PCI SVA in the way it gets there, in particular
>> not using ATS or SMMU.
>
> I meant that if there _were_ anything asynchronous, the SVA framework 
> would not help with managing it, since it is rather than point that the 
> PASID context exists independently of CPU thread scheduling.
>
> But now that you've said it, yes, I do firmly think that this is not 
> "SVA", just like SPE and TRBE are not SVA either. There is no IOMMU, 
> it's a CPU component using the CPU MMU to do CPU things; in this case 
> apparently a clever trick to effectively implement custom data 
> processing instructions without impinging on the ISA or system register 
> space ;)

Huawei's Uacce, Intel's IDXD and presumably Microsoft's accelerator
in Cobalt have pretty much the same goal, aside from how each one
gets to the user data:

- Intel and Microsoft use SVA with a shared hardware workqueue,
  passing the PASID of the running process through enqcmd/st64bv0.
- Huawei and AMD use dedicated workqueues, with the PASID
  configured in the hardware by the kernel driver, using
  movdir64b/st64b stores instead of enqcmd/st64bv0.
- IBM shares the CPU's page tables and TLB, which indeed is a
  bit like how the Cell SPE worked. This one is strictly
  synchronous while the SPE is asynchronous on the hardware side
  (spufs makes it appear synchronous to the user to simplify
  the kernel interface).
- Arm CLA like IBM uses the CPU TLB, but this one does attempt
  to do it asynchronously, and using plain MMIO instead of
  st64bv0.

So there are at least three dimensions in this:

a) MMIO store vs enqcmd/st64bv0 transactions
b) IOMMU vs CPU TLB
c) synchronous vs asynchronous

My goal for the enabling st64bv0 was to keep the arch/arm64
code portable and make it work the same for all combinations,
but that means it has to interact with drivers/iommu/iommu_sva.c
for Microsoft's code to work, and I ended up with the SVA
code in charge of dealing with the non-IOMMU side.

In IBM's case it would be sufficient to just always enable
st64bv0 support for all processes, but that would mean
that the arch/arm64 core code has to know (a little bit)
about device driver details.

Maybe splitting iommu_sva_bind_device() into two functions
would help here? This way we can allocate a pasid for the
Intel, Microsoft, Huawei and AMD drivers but not IBM, and
enable enqcmd/st64bv0 for Intel, Microsoft and IBM but
not Huawei and AMD. I tried this originally, but struggled
to come up with a good representation of the task's
combined pasid/st64bv0 state in current->mm->iommu_mm
or elsewhere without introducing awkward corner cases if
you have have both in the same task.

       Arnd
