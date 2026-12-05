Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491943;
	b=V/SgKqPosZN0G3DTmyGr3sI+if3g+8b1sgR9/RsQU1Sqc1BFKPsAQK7sI6FWJhqtzmKS
	 qBd1XLJKFedzBDrqwbKyPCJK8fjHvtOeHwsex1dF9S867o0D/O4uertGThe8ZHTyPPqm+
	 tJUA7IiXx0VI2kQorlOWgreTfXF5Ut5GOpRihPOCPpwk9PPHVH9KkzbR/+pq4eRk/4+ik
	 Mj3S+hk8EimdwpniepYIxCrGfMbJT7+akDPL1/hdr9A0hWUR4kViN2oXg23nEvmXC+fXt
	 eUBOKN6IB1BFKLYfPyHFoIjun5xO09tbay0pySBnpGT9Z1FbhOVtJkFZeZle9tpV9DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491943;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IZ+31CnEHLnzOJAox05yCws4WvMlnUFRkx5M/XkwOJA=;
	b=CAs4GXHgHZRcVMqcCVvfGRxUwheuZifwH7lPyu2tVadH8zU9m1yFrYq+R6WV4Erbb5y7
	 5e3G31dQJR4IzpdCU95KdDfrPqJYvyp5U/KbKelpXW1DUm4a6bHWGcJP13qXTy/LeoZw0
	 XjwOnYR58wBMWNlC31LvHICPe8aOYX6MviZFjlZU5OykQ+KGEGTW2wYK3ifL+z2WPRzMT
	 y3H0i3/qji5aFU0ypzWqmCXP7DO+TRqtvLFiT2n18T+Z8OQGlPqFR6aZ8KgxIlqPKvK4C
	 gHZyL3APi3BcbFNKWkmSmgssxEqd6+3SAn475BTy/mroU7VtGhtZHUFwjaTZAcmR7ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxSMPaLC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412EF606A31F;
	Sat,  5 Dec 2026 17:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxSMPaLC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9773E1F00936;
	Sat,  5 Dec 2026 17:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491942;
	bh=IZ+31CnEHLnzOJAox05yCws4WvMlnUFRkx5M/XkwOJA=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=lxSMPaLCOtuozS4wpqIoYNndMTxZuB6yHr9mQlP3dqcm8/YdusfwjU3U2CixpiRbs
	 E2Hk4dwdRxD5dbCvwb/J5PEIxdLsScyc4JAEyzOCIhuL403k3fz3f7phXjSH5ZY1pw
	 2XBZhqCl9vRgcpiEzUidg87L89kHbvSwiUh47q3oR2mWMTb+I+Z5m+LHJlncUkt7LB
	 vMYEbZ7sVuXzD5kXTXK4UKNX38XmtjIgBiJS6dO0/kUE5Ycl+6DAqa0j9fpgz9DXqh
	 Nci6zy0tgwyCqBFTu6zcpD0beO7ZDJXH0Pv0T5Rji1gnUfNWn7f7r4dhMSrB5tUseM
	 qE+NiZmndVz+w==
Date: Sat, 5 Dec 2026 11:32:21 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Niklas Schnelle <schnelle@linux.ibm.com>,
	linux-s390 <linux-s390@vger.kernel.org>, linux-pci@vger.kernel.org,
	virtualization@lists.linux.dev, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH v6 0/4] PCI: Fix isolated function probing and enable ARI
 for s390
Message-ID: <20261205173221.GA978088@bhelgaas>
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
In-Reply-To: <sashiko-outbox-250092@kernel.org>

On Fri, Dec 04, 2026 at 03:25:42PM +0000, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 4-patch series:
> 
> - Patch 1: no issues found.
> - Patch 2 ("PCI: loongson: Handle missing function 0 explicitly..."): 1
>   potential issue (1 Low)
> - Patch 3 ("PCI: Fix isolated PCI function probing with ARI and..."): 2
>   potential issues (1 High, 1 Medium)
> - Patch 4 ("PCI: s390: Handle ARI on bus without associated stru..."): 3
>   potential issues (2 Medium, 1 Low)

Let me know if these are false positives or if you've already sussed
that out in previous postings.
