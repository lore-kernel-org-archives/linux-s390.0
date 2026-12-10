Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926582;
	b=z9CY+pUaLwmZKzsseNFP8jfoCCRbwLvATu6MUrhlldGaZPGA7OVXhV/C7lQT7MVhVnOb
	 uBrZPmLi/peS1uVSPK9JVsvmIOPJthYUBwmWMmBZbwxpFYU3WLV3SQ9P43UVcOExdze9A
	 Xm4KWJ4W5Yluwro3ThQbTIF60wurIGeDsxV/HiJwYbQAM/mo7e7PPkUf0zlNT/4Y3sDgd
	 qWx8oZz5sFKypxmwVu3brRcyf2OZvrifaIDAT4yA84mUxkTS/MIIIide3YVyeTCdQxzTv
	 KE2oeO2WkKHr4oaUweKa2nICxlelfuN4gPzXzVkYXFY2Zvj/AGkQd/IsHbZTxgLsyBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926582;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=GKkiLyj3gbtL3j8vCX0AkILTyVsV0+TecQ867UZplAI=;
	b=HShNKUAEvkEIFBTA4u/uc8IN1laIYyns8h9CwFaEtAdUy4AFyljGT8sjTJNUpvpzMIxl
	 5V93Afm6T0WDdOGE7DDszINFiJh2DV9IIzIGukwP77NZXItB0P/7Akf057zCyEw3tTh+2
	 4HnYR/YJwkb+6mo3xTpBhZldGRo8ga/QoTK+xaIOsNvl+5FfFZGJwJSXmfMUOoZzdeqbe
	 UnMWJ/IRObdyn3cny7km5M7FUyYkEJwCkbALCdYqtJ4C1k1NYdHGn/iFJ51ehxJHYMV0f
	 BbxhfZ7Ykr8A+IeSqLfiXydjAuR+hJNULfUBVE3JC6SYB3zbrP93MwGQbnyklovAXkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=U9Mf4O6q;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9A2D606A68B;
	Thu, 10 Dec 2026 18:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A2D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=U9Mf4O6q
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 31F801476;
	Thu, 10 Dec 2026 10:16:18 -0800 (PST)
Received: from [10.57.54.4] (unknown [10.57.54.4])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 45CD33F632;
	Thu, 10 Dec 2026 10:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796926580; bh=pRcBWqfBNVU1xJ1gL0u3P3rWcNLWi7iUYEF6BUX9wHg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=U9Mf4O6qWae2U64CEpd8hOF74mvp/tNJF8wMxkErAm6Qkto934RZNgrQclT7CVonY
	 wEWZTN6GIRqDoljO1kevL9BYenKUe1leZpBgQpPT0z/0r1Crtm5drGeKZbt24Ffrxq
	 lrZejJ4vUmr9h0tCEI/9fwCsqAaUW4Kkl6nZ+t1A=
Message-ID: <160e7ab9-7139-47f0-b9df-fe231e3f93e9@arm.com>
Date: Thu, 10 Dec 2026 18:16:15 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator
 driver
To: Arnd Bergmann <arnd@arndb.de>, Sven Schnelle <svens@linux.ibm.com>,
 Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
 Sudeep Holla <sudeep.holla@kernel.org>, Ard Biesheuvel <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Hendrik Brueckner <brueckner@linux.ibm.com>,
 Ulrich Weigand <Ulrich.Weigand@de.ibm.com>, linux-s390@vger.kernel.org
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-4-svens@linux.ibm.com>
 <15fbf9a0-b6ca-46f8-aabb-49bd06494244@arm.com>
 <53949b15-1a97-4612-8d6a-c2084c736733@app.fastmail.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <53949b15-1a97-4612-8d6a-c2084c736733@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-10 5:40 pm, Arnd Bergmann wrote:
> On Thu, Dec 10, 2026, at 17:12, Robin Murphy wrote:
>> On 2026-12-10 2:42 pm, Sven Schnelle wrote:
>>
>> As far as the rest of the driver goes, the lack of any kind of
>> synchronisation is rather disconcerting. What prevents TTBR0_EL1 going
>> out-of-context while the accelerator is... accelerating? Certainly not
>> SVA, that's for sure.
> 
> The st64bv0 instruction in this case is safe because it is executed
> synchronously and there are no background memory accesses once the
> instruction is completed.

OK, then it would be nice if the patch made that clear. For all I know 
the payload of the ST64 might just be some source and destination buffer 
addresses and the return value signifies "you are number 37 in the 
queue, I'll have your result in 5 minutes."

It would not have been my first guess that you can offload enough useful 
work behind a single atomic memory operation without blocking 
asynchronous exceptions for an uncomfortably long time, but oh well, 
interesting!

> It is SVA in the sense that there is actual hardware using the
> process page table to access its memory transparently, but it is
> different from PCI SVA in the way it gets there, in particular
> not using ATS or SMMU.

I meant that if there _were_ anything asynchronous, the SVA framework 
would not help with managing it, since it is rather than point that the 
PASID context exists independently of CPU thread scheduling.

But now that you've said it, yes, I do firmly think that this is not 
"SVA", just like SPE and TRBE are not SVA either. There is no IOMMU, 
it's a CPU component using the CPU MMU to do CPU things; in this case 
apparently a clever trick to effectively implement custom data 
processing instructions without impinging on the ISA or system register 
space ;)

Thanks,
Robin.
