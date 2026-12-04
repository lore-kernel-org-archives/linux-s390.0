Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406030;
	b=vRbKhbTvbVEt/de+L+O71RM7vi0NRxuPvEF4pbp2bS1zEbAYe2JxwJZxL41WnK6nHhK2
	 CrUsHmFrr6r5LZTw9Pced0rNi4275j9RGJitJL+bUWhQwe5JIqN0xkwIi9q27aFgSm6tq
	 HEVJwkh2drmRSqmOLlO4WfRyknWIhXLZowkEkTIeST+SdTgWIR1z9bQxbKMg/XujGkl3G
	 sFiowzg/4XcgtXMTdLy1/GLYmexfwYJ2XTwknzNYA12xsyIDByYDSlLuHaAENChQIAT0V
	 F4lTvPsVjN7qheqFmu/jLHjEvEQwH1IvUdlbQe0CNY2NZ+dEYvBJ8b4FlKdWpJUtIEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406030;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:Cc:To:References:
	 In-Reply-To;
	bh=SXNcbZMp9MD04ILVCsQ7clPuLpPfuY/E2nsSN3qaiRE=;
	b=oDRRSgnJPgeS9CrC38iT1bgMyUbPQbEMhlxNKrH+YAd4DGkaNrOl+zWKZv/aHAD3s0DR
	 0wh7FHnC7oKrA+F3uQ6PRHVB2s12oExCBPxBrJtYBdBs2XMbLM1dZD5Eic8nDorL/uzP1
	 2LreMa40LPlE805+LzLMcYB6OW8jnbTNGlaDkQJBcu6nXD+gPZg2ZtiiHWxtnp0pEdHda
	 WN7ljWAnCBOB2YFO2Fj+c0X0ofnKzm+Z6tCPN9TsExeO8Fm5h1+xbV2d6+v/WteR9LC3e
	 mvksLVJmPEkJRPqBwo0RVWwU9r4LjmJJI/h2kUr35/c2BIBWw66xbObzjFET6gFrqcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErhZoaEK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F164606A330;
	Fri,  4 Dec 2026 17:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErhZoaEK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5116F1F0093B;
	Fri,  4 Dec 2026 17:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796406030;
	bh=SXNcbZMp9MD04ILVCsQ7clPuLpPfuY/E2nsSN3qaiRE=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=ErhZoaEKkLX9qkguRbwWpQt8koNah6ZaSmmFchyasrXEZ8dRtyAj282cFmpup8IUY
	 G841RsPA5V9rdr/4FapGa1gbMADlQQSYbXMvVOClm47KDkzOIQfskzraklycchoeV9
	 7qVJXtq4qP5CvZ2BE3Y4f8G1nkG3rM6UwljESmuc8WbdL9x8V4L6gBiunj9Aq6/gKU
	 DeX3jHBBxolzr+Z6GaBDUCEBDM8LKUwZneocsnT8tLg3CYh2g81gkaXBEchmQhtjg9
	 sL9qZWE7b0UImYrkHlw81P9jGHQP2gDsfIVvz10qk+uVoiz8PwaT02gutgYPxPKsbe
	 c12A3oehcgwOA==
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 18:40:13 +0100
Message-Id: <DNC4S9XJ6BSH.29EIQCPI9PCEY@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v3 00/11] driver core: Disable driver overriding by
 default
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Bjorn Helgaas"
 <bhelgaas@google.com>, "Alex Williamson" <alex@shazbot.org>, "Stephen Boyd"
 <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>, "Jerome
 Brunet" <jbrunet+clk@baylibre.com>, "Srinivas Kandagatla"
 <srini@kernel.org>, "Liam Girdwood" <lgirdwood@gmail.com>, "Mark Brown"
 <broonie@kernel.org>, "Jaroslav Kysela" <perex@perex.cz>, "Takashi Iwai"
 <tiwai@suse.com>, "Gary Guo" <gary@garyguo.net>, "Jonathan Corbet"
 <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Johan
 Hovold" <johan@kernel.org>, "Michael Kelley" <mhklinux@outlook.com>,
 <linux-doc@vger.kernel.org>, <driver-core@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-spi@vger.kernel.org>, "Bjorn Andersson" <andersson@kernel.org>,
 "Mathieu Poirier" <mathieu.poirier@linaro.org>,
 <linux-remoteproc@vger.kernel.org>, "Eric Farman" <farman@linux.ibm.com>,
 "Matthew Rosato" <mjrosato@linux.ibm.com>, "Halil Pasic"
 <pasic@linux.ibm.com>, "Vineeth Vijayan" <vneethv@linux.ibm.com>, "Peter
 Oberparleiter" <oberpar@linux.ibm.com>, "Heiko Carstens"
 <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger"
 <borntraeger@linux.ibm.com>, "Sven Schnelle" <svens@linux.ibm.com>, "Tony
 Krowiak" <akrowiak@linux.ibm.com>, "Jason Herne" <jjherne@linux.ibm.com>,
 "Harald Freudenberger" <freude@linux.ibm.com>, "Holger Dengler"
 <dengler@linux.ibm.com>, <linux-s390@vger.kernel.org>,
 <kvm@vger.kernel.org>, <linux-pci@vger.kernel.org>, "Nipun Gupta"
 <nipun.gupta@amd.com>, "Nikhil Agarwal" <nikhil.agarwal@amd.com>, "Ioana
 Ciornei" <ioana.ciornei@nxp.com>, "Longfang Liu" <liulongfang@huawei.com>,
 "Jason Gunthorpe" <jgg@ziepe.ca>, "Yishai Hadas" <yishaih@nvidia.com>,
 "Shameer Kolothum" <skolothumtho@nvidia.com>, "Kevin Tian"
 <kevin.tian@intel.com>, "Julian Ruess" <julianr@linux.ibm.com>, "Ankit
 Agrawal" <ankita@nvidia.com>, "Brett Creeley" <brett.creeley@amd.com>,
 "Giovanni Cabiddu" <giovanni.cabiddu@intel.com>,
 =?utf-8?q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>, "Eric
 Auger" <eric.auger@redhat.com>, "Mostafa Saleh" <smostafa@google.com>,
 "Pranjal Shrivastava" <praan@google.com>, "Simon Song"
 <xinmengs@nvidia.com>, <qat-linux@intel.com>,
 <virtualization@lists.linux.dev>, <intel-xe@lists.freedesktop.org>,
 "Haiyang Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>,
 "Dexuan Cui" <decui@microsoft.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 <linux-hyperv@vger.kernel.org>, "Abel Vesa" <abelvesa@kernel.org>,
 "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam"
 <festevam@gmail.com>, <linux-clk@vger.kernel.org>, <imx@lists.linux.dev>,
 <linux-arm-kernel@lists.infradead.org>, <linux-arm-msm@vger.kernel.org>,
 <linux-sound@vger.kernel.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>

On Fri Dec 4, 2026 at 11:47 AM CET, Uwe Kleine-K=C3=B6nig wrote:
> Danilo Krummrich wrote that he expects a stable branch won't be needed
> and just taking the whole patch set via driver-core should be fine. I'd
> give him the responsibility to judge if the patches without maintainer
> feedback should be picked, too. If you're such a maintainer, an ack
> would be helpful for sure. That would be:

On this point, I think it makes sense to provide some general context.

For a treewide series that is a consequence of a subsystem API change, and =
given
that the changes are sufficiently trivial or purely mechanical, it should
usually be fine if not all of the patches have explicit ACKs (and as always=
 this
is also a case by case consideration).

In my opinion it is more important to make sure the underlying change (whic=
h is
often the more interesting one) has enough visibility to the other affected
subsystems and drivers and that people have enough time to have the chance =
to
chime in.

IOW, the interesting part is not necessarily the one that touches another
subsystem's files. This patch series is a great example of this: It is the =
first
patch of the series which touches driver-core code that is a change for eve=
ry
bus that uses the driver-core's driver_override feature, whereas the other =
10
patches are purely mechanical to preserve the existing behavior in some pla=
ces.

That said, I do of course prefer to gather as many explicit ACKs as possibl=
e and
I usually send a few reminders before picking up treewide series (which the
driver-core has regularly).

(For this series, you already did this in your cover letters; thanks for do=
ing
this!)

With regards to routing, my experience has been that (most) people consider=
 it
unnecessary noise to have to pick up trivial or mechanical changes that
originate from another subsystem changing its API (contract).

When I generalized the subsystem-specific driver_override implementations i=
n the
driver core, I offered to route the conversions through the corresponding
subsystem trees, since some were not entirely trivial.

I remember that Linus questioned whether splitting them across those trees =
had
any advantage, given that they were adaptations to a driver-core interface
change, and indeed, nobody seemed interested in picking them up themselves.

> - patch #6: PCI: Allow untainted driver_override for PCI stub drivers
>   Bjorn Helgaas <bhelgaas@google.com>
>
> - patch #7: vfio: Allow untainted use of driver_override
>   Alex Williamson <alex@shazbot.org> (I assume that one is fine, too,
>   given he is the author of the patch)
>
> - patch #8: uio: Allow untainted use of driver_override
>   Greg Kroah-Hartman <gregkh@linuxfoundation.org>
>
> - patch #9: clk: imx: scu: Allow untainted use of driver_override
>   Stephen Boyd <sboyd@kernel.org>
>   Brian Masney <bmasney+clk@redhat.com>
>   Jerome Brunet <jbrunet+clk@baylibre.com>
>
> - patch #10: slimbus: qcom-ngd-ctrl: Allow untainted use of driver_overri=
de
>   Srinivas Kandagatla <srini@kernel.org>
>
> - patch #11: ASoC: samsung: i2s: Allow untainted use of driver_override
>   Liam Girdwood <lgirdwood@gmail.com>
>   Mark Brown <broonie@kernel.org>
>   Jaroslav Kysela <perex@perex.cz> (?)
>   Takashi Iwai <tiwai@suse.com> (?)

I'll pick this up soon and give it a few more days in driver-core-testing w=
ith
ACKs (and of course objections) still welcome.

Thanks,
Danilo
