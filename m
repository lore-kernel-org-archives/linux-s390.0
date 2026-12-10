Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918596;
	b=FUGN/w2CuvkHjqrZuDHTrjjuuENRtnY6yFE9iWE500+wZxQ9LmSvuNY6V/bC5/pHJwmB
	 iDRxHwv9o8Txs6YUxBNMLOXHI9kFIKOecqrnLuwTVauGunPbofNtBkxP7H5qBgOfwtngn
	 BWln3+xH/ShJDGWieQb+3IF11iOtK345+GbdbJyDhGtV8YIJAyGnT46aoye70HR09k1c+
	 APiIonSS/rzXd62XBImmrKltKAu9s46ubuUtneWRuMdSQY5wA3e2LtOuBTQsOBpnHN7qL
	 mJX4ddbN8YVrskJnYrOEDLY0cPwwleDND3IAIOHwrSbnkObirDickEOA9mToMUzPNWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918596;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=w86F2CmC3UUQntodNOGve9X5jtmb8DGB7epnAgC9EYs=;
	b=4Q4dIyW9RTn1kxQKRDouy7hMwHw0JFvy5JbENqXrML4X3a2wFaZJYGj7BKAhLLK+GfNq
	 Ue1IHPS7n0UFrnodWmGRNPFH7299ffe+cWbLqlCoCqarjq0kfPu7RIqC5WvH+KkIAjAyx
	 8Z0hAbZ2iRYgqCfC98+8EbcuMHVeLY2LvVG2f3BMRAqvysF2UikdlGXIvMXX5PVlsmMpr
	 Vx5nfhOmOteuMEaxsUEf5i8wHp+jh2603R77un3NpNmsqPwjY1wu2MUSSVP9IUx6wAaw4
	 j+gdkYAPGlMt6dE0dlxaw89o3lrRgakObnfHHGFb7FZDf6FA0Jxh+G1wuI8tSLrqs/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=MsQTf0P7;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HX1kWcwa;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D69606A31A
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 16:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=MsQTf0P7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HX1kWcwa
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 647991D002F2
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 11:03:15 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 11:03:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796918585;
	 x=1797004985; bh=w86F2CmC3UUQntodNOGve9X5jtmb8DGB7epnAgC9EYs=; b=
	MsQTf0P7+JLeOf7iOV1ysIDTGCwxNVUSXibIHX0tjR5ag9IxUCZtn2fZ0/NBhLjj
	l6Uik3OJiVvQ2/TCPMO582AwxSK0mm93gvDlx4PYGiZX/Fa2Ra/v7wIWYMAllRzo
	/hd6EYPMG5SRd/bUsTcgSSlxfGDgFN2eMHLrZwhJdHcFQXn4KZZ3xPyXXD8TnZVR
	ZsIJsyEKayozICqY2dsOiEPzYgiMQJGOyDbOTPTHJx+jJUIAFJmyPmTGl09L09mW
	gZH0wEid4ZQeczJ68NrneZoYvRkwPqGhmU9eksYDRDqlPycVgcJztImniaFiUX92
	h3KgGZ25+UW7Ol23kpFitg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796918585; x=
	1797004985; bh=w86F2CmC3UUQntodNOGve9X5jtmb8DGB7epnAgC9EYs=; b=H
	X1kWcwa46OaqIk6xU/93eSoUMzSCF++EZ4nUjaZa/WvPLz9AFsHxFd30cgqOKFdD
	qui34faW8COYLzzfS6C52L6fetDPc1Q8ZDb4Gn269oH91/ZRxSzQGZyJmpEmEWdc
	JyRay9e9IZkDFOKgc2Idc2rjiI7GSm20hPfn/Wes8OcfPcmJzliyW3VodHM7pkpL
	Pu+ycjkrE+G47OKLMYdpe0ndmEzw55nn19y+P+dkfKYazFqAohlmbgD0CJyoTo+e
	Z0tyTKySskSzm9sJkbmrJSTaBmUEynBvSig9yVTJLRdLo2VIjZISUoS6Zfu7hyId
	R0ZzoDXpydnQfYtkxQWtw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796918585; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LXMzOTBAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:tT1MQslovjJIHbKAlVFKpO/zIKaFG91cna9KlgQHrB1huAv
	aSc9SZw5czZf0ZEgKV21y8eguivaRUc2/nib9VGmA4eYSS/evG/glCnWqBgSI1fG
	Qg1jQQ9+PajLswoFl46paa6sJXRTeyn2yJdPdVqmoOQuhXjTLGRp+O2gaVuOFUre
	PvUknpvrEC3mSCLZASvYJfTXCEvEj3JxcdJm5S6x1zelcZrP0Mple9jf2X0ksqd+
	MIj6tx90estZWva7EMnn0xSs912nq4e0s3LXo1Tkjn70sNfQxRaHwELYyPLmBxyy
	1V14CZlc81BIJqFfaRvtVPvGmvQ1SSvEvWo5iPQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ENhhyPQDl5qb7/LclfVMQRFewWTi2RjbHqZ7yRF+Xus=:rNGdR6muScnAvdR24YqZ1lzTwjzCFSjWnU9YrZx/ymw=;
X-ME-Sender: <xms:M80aazxy8Dbfckr13HTu2rCGWRsdBcOLZf211E5KDsmNmdonqRGIGw>
    <xme:M80aa2Ff4Z05mU-vrPXrcZ1t7Rgox7qm5taeDRFhNlkHZk72AgTx1Za1RDlJ4PX7B
    8B43VeMRPvhytMXtVMhLxuelMnkuDne-ZzGaAdMYKzUnvEriAkahHsDFw>
X-ME-Proxy-Cause: dmFkZTG0LAWwF08YB/T8rIij62TSFx5xE2AVErOf6+7eWOI93EhdCLSJpsz9VPISSeNuWz
    idtXmDOa03OdPoxb+cpaI4eink0KQ83COoZp2/6gMFAd0CBm2Kq/TREL0tyRPzjaZ5eJdL
    NmLkGX9ONYZWgB9bLL0X7gjeHOTpVZcg33Va8q3zNRyCZEyROTMGweR5c7XJwGdnEVIOEy
    sCKNSVBr7mvBHUeWmuqEcAbb8pqmj6PPyb4HhnkqPle9UEuSB2whEI7PoF78jORIt+D6mU
    pDC44l1SO0aLRT0RzaqXBKgq9D8FJUxYQiPD3KWb8yLYnJ4W3p6PIKOCDh0D6RSGw4nkEO
    S1cGcMAz3dZWHB1h/2EjzSICmqHlXA/zma8QNyjOwPeGq2C5y72nFHuBgk38yuvF9oZ1ki
    JLPrfxR+7/CK3QWx794xU9mh8Ar/bOaSSvJ3SYo+2C2/Z9MQZeFYicy4fQg5JPYTBDIAg2
    sqSk/TPp88LHiFp8xtl00I7v4/CgqU2Tcn2sadZluwcztNFkx+3UpuW/Jt1M1aKpF6+9OF
    CWTzjp5Q0Nr6nziO9D23zXkWSFLc1rN0jwlEQrQmkrE6s0zouxc4r2Eb2zroQXp3gz3AdO
    zLxoSBLktXO11fhK5kPYbRMWS5wp1i200yvanpY+PFbt9Ca9pyGMizTpkQrg
X-ME-Proxy: <xmx:Ns0aa7IYJcHIybC-fIyxtw3nwAGJXIH_gg-Kfo5i2rtDwLDtlPW4Lw>
    <xmx:Ns0aa51IudOaFN2tCJR4ZkfwzqbkiF4beqrGDQu5oYNHW61jOhjPRw>
    <xmx:Ns0aa6WrnMA0lMBsKtPsSiyEU6kkUUzRnL__flTa--Eo7vX4TyrqDA>
    <xmx:Ns0aa_XuL7SkS2BDg6G46L8CJFNu-TKccjhAa2sMEON9GmrOAx5bCA>
    <xmx:Oc0aa6Mm4dPoGCtEV198VLSE6DxLFbyjXOwH9RGWpb1dtVl1XFMbPH_K>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id AE81832A00A0; Thu, 10 Dec 2026 11:02:59 -0500 (EST)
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
X-ThreadId: ALRtkti0wgqB
Date: Thu, 10 Dec 2026 17:02:39 +0100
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
Message-Id: <b4bbf75a-15d4-461f-a1f5-e78717d85b29@app.fastmail.com>
In-Reply-To: <ee186ca5-4523-40cd-ae9c-a3e414e7562e@arm.com>
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-2-svens@linux.ibm.com>
 <ee186ca5-4523-40cd-ae9c-a3e414e7562e@arm.com>
Subject: Re: [PATCH v2 1/3] iommu: sva: allow SVA without PASID
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 16:21, Robin Murphy wrote:
> On 2026-12-10 2:42 pm, Sven Schnelle wrote:
>> From: Arnd Bergmann <arnd@arndb.de>
>> 
>> On devices that are tightly integrated with the CPU and use the regular
>> page tables for synchronous commands, the PASID is ignored and the
>> actual ASID is used in its place, on Arm CPUs this is in TTBR0_EL1.
>
> This is unhelpfully vague - how does a device "use" pagetables for 
> "commands"? What is "the PASID"? From an Arm perspective, "devices that 
> are tightly integrated with the CPU and use the regular page tables..." 
> immediately brings to mind features like SPE, TRBE or especially the new 
> CLA thing[1] - which it sounds like this kind of is but not - that don't 
> have any obvious association with SVA or PASIDs at all.

The driver in patch 3 exposes an MMIO area that is accessed using
st64bv0 to pass command descriptors into a device. The device itself
is not connected to an SMMU and only accesses memory synchronously
while the CPU is executing the st64bv0 instruction, so it is able to
use the ttbr0 page tables and not need a PASID.

>> Create a new iommu_sva_bind_device_no_iommu() interface that lets device
>> drivers install an iommu_mm object in an mm for such devices.
>
> Why? The first paragraph has just gone to pains to explain that whatever 
> this is neither needs nor can even use a PASID, so why on Earth do we 
> now need to do all this hackery to set up fake SVA just to allocate a 
> fake PASID to then not use?

The idea is that st64bv0 can only safely be enabled in a process that
has a valid PASID, because the same process can in theory use another
device over PCIe that does use the SMMU PASID feature. iommu_sva_bind_device()
ensures that all devices that successfully call it are able to share the
same PASID.

I'll update the patch description to clarify this.

My original version (not posted in public) did this differently
and would set "iommu_mm.pasid = IOMMU_NO_PASID" for devices without
an IOMMU. This would be fine for the IBM accelerator case, but ended
up being more complex to implement and artificially limits
processes to access either PASID-based devices or this device.

>> As before, multiple SVA devices can be used by the same process as long
>> as all of them are able to use the same PASID. When a device without
>> an IOMMU enables SVA, the process will still allocate a PASID that can
>> be used for any other devices accessed by the same process after a
>> successful call to iommu_sva_bind_device().
>
> The code appears to imply quite the opposite of that, since it 
> apparently allocates the fake PASID from a range many orders of 
> magnitude larger than the largest real PASID could be (in PCIe at 
> least), and that's before we even consider that devices may not even 
> support that much. Thus if anything it appears to have the maximum 
> possible likelihood of _not_ being usable by "any other device".
>
> Yes I'm being pedantic, but things this non-obvious really warrant being 
> explained properly.

The allocation should normally get a small number that would work
for any type of IOMMU (or none). Unless I intentionally pick
the IOMMU_NO_PASID case, any limit would be artificial, though
maybe limiting it to a 20 bit number would make sense since that
is the largest that any PCI device can do.

      Arnd
