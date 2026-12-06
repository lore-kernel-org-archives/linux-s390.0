Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579574;
	b=D4Nj9YyPYZAQl38OZItxh1iAl8v8N1LUE6MoqvLQx+OL92NVlrsZRj6UnQ2j/Jl4U8b9
	 aSEMuU3BMvEiK/EgmkATYit2HnwXtpiRvgMmdUkiKyuZj+2JSpJmxKDje+ki+tgN2ihAM
	 mb3bcycBGQcHstsXjRAIo3K3dii4PQan5tWARfIjpsk/Jzqj30lu3NA5msDjrKewsNgGe
	 Y0sREVvrenSFo6JeOuEPMFaTAjhvbhtPC2zqZSjbhkMgrAPKZ7sk4ja9X45rbmx7X96N4
	 RSlCuHLEichQHqeAKG+UG9YL3y1IP1NrY7K3L4QqbJ+tynvdcmn/H5226Z4PPHHtbWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L4yCxeNs4lYeTURo7G3TkjmRoE6TrWOWh8muLGMfhe0=;
	b=RX1cw3YxqMca3Ph2a6AydSDMb1RHoe9QCORnvsUdnplAhJpCsrtuie4GnOmIl+fzuN/3
	 dSYvRxcxK8buuBrsUJV2XqU2eV9a6ITIjd2/9twPabElsFKvEXI4oEQY+yT6yVyZNc0Jv
	 SYF8w3I903qrZ+Q6UavzY2Yk0oSLWHqklhuh01/j/kGxitnzqQGwj49HYvFmk9b3Xi5jl
	 DQ2+FnUHg8lbm9Lvc2P6ovRlXGDSZ5HfVbVScnI4UgzFwotHAi0COTQJPqrfmj9Rypvbo
	 waSW1VgIXT6ngvi9k4xN30WfTAy8cazOTFvIWuNSQUhPqKNczR9PZ3g+uk/WWSgOnuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9hd5fW0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0B1606A31F;
	Sun,  6 Dec 2026 17:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9hd5fW0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7F2F1F0093B;
	Sun,  6 Dec 2026 17:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796579573;
	bh=L4yCxeNs4lYeTURo7G3TkjmRoE6TrWOWh8muLGMfhe0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y9hd5fW0B//1VLuwDDBU7Q7B5dTaNW1+vlczwnoYVIDfxQjZeStJYPkhtormeHDfo
	 2RdbDAwQAFnbIdyAkP0XLYHQCIjJbNyjCHcU4yxPwD9a56PfGcfFA8WiFFKbKZ8OYV
	 rIXh4Ia6Ss0WbHRrYjPISglTuVP1xAHsH5SnCTBrgKJ85FYryfYemH76uu9D/8aFOM
	 EPHFKnB84asGNLQVujXbeuACBIGhtOYVvMh8ELlZRXCxw6LRLRB3g7S2O+McOpMLit
	 Kl4DNP3Qx45ELzKxPzvc6QocrUAgxYc73dMssSfwlybWpljNg4zUS4bZp0ScsIIUzi
	 cFitDdbObGoEw==
From: Danilo Krummrich <dakr@kernel.org>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Alex Williamson <alex@shazbot.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Gary Guo <gary@garyguo.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Michael Kelley <mhklinux@outlook.com>,
	linux-doc@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-remoteproc@vger.kernel.org,
	Eric Farman <farman@linux.ibm.com>,
	Matthew Rosato <mjrosato@linux.ibm.com>,
	Halil Pasic <pasic@linux.ibm.com>,
	Vineeth Vijayan <vneethv@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Tony Krowiak <akrowiak@linux.ibm.com>,
	Jason Herne <jjherne@linux.ibm.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	linux-s390@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-pci@vger.kernel.org,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Longfang Liu <liulongfang@huawei.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Yishai Hadas <yishaih@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Julian Ruess <julianr@linux.ibm.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	Brett Creeley <brett.creeley@amd.com>,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	=?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
	Eric Auger <eric.auger@redhat.com>,
	Mostafa Saleh <smostafa@google.com>,
	Pranjal Shrivastava <praan@google.com>,
	Simon Song <xinmengs@nvidia.com>,
	qat-linux@intel.com,
	virtualization@lists.linux.dev,
	intel-xe@lists.freedesktop.org,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	linux-hyperv@vger.kernel.org,
	Abel Vesa <abelvesa@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Sylwester Nawrocki <s.nawrocki@samsung.com>
Subject: Re: [PATCH v3 00/11] driver core: Disable driver overriding by default
Date: Sun,  6 Dec 2026 18:52:33 +0100
Message-ID: <20261206175233.600437-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
X-Patch-Reply: applied
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri,  4 Dec 2026 11:47:18 +0100, Uwe Kleine-König wrote:
> [PATCH v3 00/11] driver core: Disable driver overriding by default

Applied, thanks!

  Branch: driver-core-testing
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/11] driver core: Disable driver overriding by default
      commit: 9472d33e3998

      [ Fix minor checkpatch.pl warning. - Danilo ]

[2/11] spi: spidev: Allow untainted use of driver_override
      commit: 86906ece7c8c
[3/11] remoteproc: Allow untainted use of driver_override
      commit: 0593bda788bb
[4/11] s390/vfio: Allow untainted use of driver_override
      commit: 590d09489cb3
[5/11] s390/cio: Allow untainted use of driver_override
      commit: d3793d6151b5
[6/11] PCI: Allow untainted driver_override for PCI stub drivers
      commit: 843169b87ed0
[7/11] vfio: Allow untainted use of driver_override
      commit: 17e95515140c
[8/11] uio: Allow untainted use of driver_override
      commit: f171b3002c24
[9/11] clk: imx: scu: Allow untainted use of driver_override
      commit: 253a46337e85
[10/11] slimbus: qcom-ngd-ctrl: Allow untainted use of driver_override
      commit: bb17fcdd19af
[11/11] ASoC: samsung: i2s: Allow untainted use of driver_override
      commit: e573003a3710

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are in the driver-core-testing branch and will be promoted to
driver-core-next after validation.
